[CmdletBinding()]
param([switch]$CheckOnly)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Assert-Folder([string]$Root) {
    $dir = [IO.DirectoryInfo]::new($Root)
    while ($null -ne $dir) {
        $dir.Refresh()
        if (!$dir.Exists -or ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Missing or linked folder. Stopped.' }
        $dir = $dir.Parent
    }
}

function Read-Record([string]$Path) {
    $item = Get-Item -LiteralPath $Path -Force
    if ($item.PSIsContainer -or $item.LinkType -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or $item.Length -lt 1 -or $item.Length -gt 1048576) { throw 'Unsafe file.' }
    $stream = [IO.File]::Open($Path,'Open','Read','Read')
    try {
        if ($stream.Length -lt 1 -or $stream.Length -gt 1048576) { throw 'Unexpected size.' }
        $hash = [Security.Cryptography.SHA256]::Create()
        try { $digest = [BitConverter]::ToString($hash.ComputeHash($stream)) } finally { $hash.Dispose() }
        $stream.Position = 0
        $settings = [Xml.XmlReaderSettings]::new()
        $settings.DtdProcessing = 'Ignore'
        $settings.XmlResolver = $null
        $settings.MaxCharactersInDocument = 1048576
        $reader = [Xml.XmlReader]::Create($stream,$settings)
        $xml = [Xml.XmlDocument]::new()
        $xml.XmlResolver = $null
        try { $xml.Load($reader) } finally { $reader.Dispose() }
    } finally { $stream.Dispose() }
    $dict = $xml.SelectSingleNode('/plist/dict')
    if (!$dict -or $xml.DocumentElement.SelectNodes('*').Count -ne 1) { throw 'Unsupported plist.' }
    $nodes = $dict.SelectNodes('*')
    $fields = @{}
    for ($i=0; $i -lt $nodes.Count; $i+=2) {
        $key = $nodes[$i].InnerText
        if ($nodes[$i].LocalName -cne 'key' -or $i+1 -ge $nodes.Count -or $fields.ContainsKey($key)) { throw 'Invalid dictionary.' }
        $fields[$key] = $nodes[($i+1)]
    }
    foreach ($key in 'HostID','SystemBUID') {
        if (!$fields.ContainsKey($key) -or $fields[$key].LocalName -cne 'string' -or $fields[$key].InnerText -notmatch '^[a-f0-9]{8}(-[a-f0-9]{4}){3}-[a-f0-9]{12}$') { throw 'Missing host identity.' }
    }
    foreach ($key in 'DeviceCertificate','HostCertificate','RootCertificate','HostPrivateKey','RootPrivateKey') {
        if (!$fields.ContainsKey($key) -or $fields[$key].LocalName -cne 'data' -or [Convert]::FromBase64String($fields[$key].InnerText).Length -lt 32) { throw 'Invalid record structure.' }
    }
    $identity = foreach ($key in 'HostID','SystemBUID','DeviceCertificate','HostCertificate','RootCertificate','HostPrivateKey','RootPrivateKey') { $fields[$key].InnerText -replace '\s','' }
    [pscustomobject]@{Digest=$digest; Identity=($identity -join ':'); Modified=$item.LastWriteTimeUtc}
}

function Get-Pair([string]$Root,[string]$Name) {
    Assert-Folder $Root
    if ($Name -notmatch '\A(?:[A-F0-9]{40}|[A-F0-9]{8}-[A-F0-9]{16})\.plist\.tmp\z') { throw 'Unsupported name.' }
    $tmp = [IO.Path]::Combine($Root,$Name)
    $dst = $tmp.Substring(0,$tmp.Length-4)
    $old = Read-Record $dst
    $new = Read-Record $tmp
    if ($old.Identity -cne $new.Identity -or $new.Modified -lt $old.Modified -or $old.Digest -eq $new.Digest) { throw 'Not a newer distinct matching record.' }
    [pscustomobject]@{Name=$Name; Temp=$tmp; Destination=$dst; Before=$old.Digest; After=$new.Digest}
}

function Save-Pair([string]$Root,$Preview) {
    $pair = Get-Pair $Root $Preview.Name
    if ($pair.Before -ne $Preview.Before -or $pair.After -ne $Preview.After) { throw 'Changed since preview.' }
    $bak = $pair.Destination + '.' + [guid]::NewGuid().ToString('N') + '.bak'
    Write-Host ('Backup suffix: ' + [IO.Path]::GetFileName($bak).Split('.')[-2] + '.bak')
    [IO.File]::Replace($pair.Temp,$pair.Destination,$bak,$false)
    if ((Read-Record $bak).Digest -ne $pair.Before -or (Read-Record $pair.Destination).Digest -ne $pair.After) { throw 'Verify failed. Keep backup.' }
    Write-Host 'Saved; old and new bytes verified.'
}

function Start-Repair {
    $root = 'C:\ProgramData\Apple\Lockdown'
    Assert-Folder $root
    $valid = @()
    $skipped = 0
    foreach ($f in [IO.Directory]::GetFiles($root,'*.plist.tmp')) {
        try { $valid += Get-Pair $root ([IO.Path]::GetFileName($f)) } catch { $skipped++ }
    }
    Write-Host "Preview only. Eligible: $($valid.Count). Skipped: $skipped."
    if ($valid.Count -eq 0 -and $skipped -eq 0) { return 0 }
    if ($valid.Count -ne 1 -or $skipped -ne 0) { Write-Host 'No unique safe pair. No change.'; return 3 }
    $p = $valid[0]
    $suffix = ($p.Name.Split('.')[0])
    Write-Host ('Device ending: ...' + $suffix.Substring($suffix.Length-6))
    if ((Read-Host 'Disconnect USB and close Apple apps. Type SUA to replace this pair, Enter cancels') -cne 'SUA') { Write-Host 'Cancelled.'; return 0 }
    $user = [Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())
    if (!$user.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { Write-Host 'Administrator required. No change.'; return 4 }
    Save-Pair $root $p
    return 0
}
if ($MyInvocation.InvocationName -eq '.') { return }
if ($CheckOnly) { Write-Host 'Launcher OK. No device files accessed.'; exit 0 }
try { exit (Start-Repair) } catch { Write-Host 'Stopped: check folder, permissions, locks and any backup. No automatic retry.'; exit 1 }
