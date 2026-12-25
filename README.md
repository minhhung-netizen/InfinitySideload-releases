# ∞Sideload (InfinitySideload) — Hướng Dẫn Cài Đặt, Sử Dụng & AI Agent Playbook

> **Bổ sung riêng của fork · Fix-Lockdown cho Windows** — [Tải ZIP](https://raw.githubusercontent.com/minhhung-netizen/InfinitySideload-releases/main/fix-lockdown-windows/Fix-Lockdown-Windows.zip) · [Hướng dẫn và mã nguồn](fix-lockdown-windows/README.md)
>
> Tiện ích tùy chọn để xử lý tệp ghép đôi tạm còn sót. Mặc định chỉ xem trước, cần xác nhận trước khi thay và giữ bản sao lưu. Đã thử với dữ liệu giả, chưa thử với iPhone thật. Giải nén riêng; không thay bộ cài USB hay ứng dụng gốc.
>
> SHA-256 của ZIP: `6B6F24A6CB97EF47C260E6D0C4BD6ECD7585F4FE504E65144E10BB001A64D381`

> **Kho tải về công khai. Mã nguồn ứng dụng và bộ cài được lưu trong kho riêng tư (Private).** Kho này phân phối các gói đã biên dịch, hướng dẫn, thông tin cập nhật và các script hỗ trợ phát hành/trang tạo icon; không chứa mã nguồn ứng dụng iOS hoặc chương trình cài đặt Windows/macOS.

| Tải bản mới nhất (`v0.1.0-b1106`) | Liên kết |
| :--- | :--- |
| **Cấu hình WireGuard cục bộ (`Loopback.conf` · 0 cần VPS)** | [Tải `Loopback.conf`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/Loopback.conf) · [App WireGuard chính chủ (App Store)](https://apps.apple.com/app/id1441195209) |
| **Cài không cần PC (iOS 27+ · `a-Shell mini` + WireGuard)** | [Tải `a-Shell mini` (App Store)](https://apps.apple.com/app/id1543537943) · Xem mục **Nhánh 1A** bên dưới *(Open Minis đã bị Apple gỡ khỏi App Store)* |
| Bộ cài USB Windows — gói 1106 (x64) | [Tải `isl-windows.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/download/v0.1.0-b1106/isl-windows.zip) |
| Bộ cài USB macOS — gói 1106 (Intel / Apple Silicon) | [Tải `isl-macos-universal.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/download/v0.1.0-b1106/isl-macos-universal.zip) |
| Bộ cài USB Linux — gói 1106 (`x86_64`) | [Tải `isl-linux-x86_64.tar.gz`](https://github.com/hongson117/InfinitySideload-releases/releases/download/v0.1.0-b1106/isl-linux-x86_64.tar.gz) |
| Ứng dụng chính (`v0.1.0-b1106`) | [Tải `Sideload.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/download/v0.1.0-b1106/Sideload.ipa) |
| Bộ chạy 1 (`v0.1.0-b1106`) | [Tải `SideloadRunner1.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/download/v0.1.0-b1106/SideloadRunner1.ipa) |
| Bộ chạy 2 (`v0.1.0-b1106`) | [Tải `SideloadRunner2.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/download/v0.1.0-b1106/SideloadRunner2.ipa) |

> 🔔 **Cập nhật quan trọng (Tháng 12/2026 — Build `1097`):** Apple đã gỡ `LocalDevVPN` & `Open Minis` khỏi App Store và chặn loopback trên `sing-box`. Từ **`v0.1.0-b1097`**, **∞Sideload** đã tích hợp thẳng **bộ phản xạ WireGuard cục bộ (`127.0.0.1:51820`)** ngay bên trong ứng dụng (**0 cần VPS, chạy offline `<1 ms`**), dùng trực tiếp app **[WireGuard chính chủ miễn phí trên App Store (`id1441195209`)](https://apps.apple.com/app/id1441195209)** và giữ đúng 2 VPN theo ưu tiên **`LocalDevVPN › WireGuard`**. Trên iOS 27+, hướng dẫn cài không cần PC đã chuyển sang **[`a-Shell mini`](https://apps.apple.com/app/id1543537943)**.

**Lưu ý về “Source code (zip / tar.gz)” trên GitHub Releases:** GitHub tự tạo hai liên kết này từ nội dung kho phân phối công khai tại tag phát hành. Chúng không phải mã nguồn ứng dụng trong kho Private. Để cài đặt, chọn các gói tải trong bảng trên.

**Hệ thống Sideload & Đa Container tự gia hạn không cần máy tính cho iPhone/iPad (iOS/iPadOS 17.4+ & iOS 27).**  
Hỗ trợ đầy đủ song ngữ **Tiếng Việt (`VI`)** và **Tiếng Anh (`EN`)**.  
✨ **Credit by HongSon (`@hongson117`)**

![∞Sideload Hero Banner](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/assets/hero-banner.jpg)

> **Dành cho AI Agent (Codex, Claude Code, Antigravity, Cursor, ChatGPT...):** Tài liệu này được thiết kế chuẩn **AI-Executable README**. Khi người dùng yêu cầu cài đặt, sửa lỗi ghép đôi, tạo icon màn hình chính, giữ phát nền hoặc nâng cấp **∞Sideload**, AI có thể đọc trực tiếp mục **[Phần 1: Giao Thức Thực Thi Dành Cho AI Agent](#-phần-1-giao-thức-thực-thi-dành-cho-ai-agent-ai-execution-playbook)** để tự động chạy lệnh cài đặt qua Terminal/PowerShell hoặc hướng dẫn từng bước chính xác cho người dùng.

---

## ⚡ Vì Sao Chọn **∞Sideload** Thay Vì **SideStore + LiveContainer**?

Trước đây, để vượt giới hạn **3 ứng dụng** của tài khoản Apple ID miễn phí trên iPhone/iPad mà không cần máy tính gia hạn mỗi 7 ngày, người dùng buộc phải ghép nối rời rạc **SideStore** (hoặc AltStore) với **LiveContainer**, kéo theo nhiều thao tác phức tạp: phải cài 2 app riêng biệt, tự xuất/nhập chứng chỉ `.p12` thủ công, mất trắng 1 slot cho SideStore (không chạy được guest app), phải tự bật/tắt VPN thủ công và không thể cài không dây từ iPhone này sang iPhone khác.

**∞Sideload (InfinitySideload)** hợp nhất toàn bộ **Trình ký & Tự gia hạn trên máy (On-Device Signer)** + **Hệ điều hành Đa Container 3 nhân (`1 Chính + 2 Phụ`)** vào **một ứng dụng duy nhất**, tự động hóa từ A–Z.

![So sánh ∞Sideload vs SideStore + LiveContainer](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/assets/vs-sidestore-livecontainer.jpg)

| Hạng Mục Chức Năng | **∞Sideload (InfinitySideload)** | **SideStore + LiveContainer** |
| :--- | :--- | :--- |
| **1. Kiến trúc Hợp nhất (All-in-One)** | **1 ứng dụng duy nhất**: Tích hợp sẵn lõi ký Apple ID/Chứng chỉ, tự gia hạn 7 ngày, kho nguồn AltStore, cài không dây iPhone-sang-iPhone và bộ chạy Đa Container ngay bên trong. | **2 ứng dụng rời rạc**: Phải cài SideStore trước, tải IPA LiveContainer cài qua SideStore, rồi tự xuất/đồng bộ chứng chỉ `.p12` thủ công. |
| **2. Đa nhiệm 3 nhân thật trong RAM (`★★★`)** | **Tận dụng 100% cả 3 slot Apple ID Free** thành **3 nhân chạy độc lập** (`∞Sideload Chính` + `∞Sideload 1` + `∞Sideload 2`). Mở **3 ứng dụng cùng lúc trên RAM**, vuốt chuyển qua lại trong App Switcher mượt mà không bị đóng hay tải lại! | SideStore chiếm cố định 1 slot (không chạy được guest app). Muốn chạy đa nhiệm phải tự nhân bản & cấu hình `LiveContainer 2` thủ công, rất dễ đụng độ App ID. |
| **3. Tự động điều phối RAM & Giữ nền phát nhạc (`Audio Pin`)** | **Bộ điều phối thông minh**: Tự nhận diện nhân nào đang rảnh để nạp ứng dụng mới mà không tắt ứng dụng đang mở. Tích hợp nút **Giữ nền phát** giúp YouTube, Spotify... phát nhạc liên tục dưới nền và khi khóa màn hình. | Phải tự chọn mở trong container nào; dễ vô tình ghi đè làm văng ứng dụng đang dùng dở. |
| **4. Chế độ Chứng chỉ mua (`.p12` + `.mobileprovision`)** | **Cài đặt OTA trực tiếp**: Tự động ẩn toàn bộ nút/lịch Làm mới 7 ngày và **tuyệt đối không cần mở VPN (`LocalDevVPN`)** khi cài đặt, cập nhật hay quản lý ứng dụng. | SideStore bắt buộc đi qua VPN loopback; muốn cài bằng chứng chỉ mua không VPN phải cài thêm app thứ 3 (ESign / Feather / KSign). |
| **5. Tích hợp sẵn WireGuard cục bộ `127.0.0.1:51820` & ưu tiên `LocalDevVPN › WireGuard`** | **0 cần VPS, 0 cần app lách luật**: Tích hợp sẵn bộ phản xạ WireGuard trong lõi app, xuất `Loopback.conf` 1 chạm sang **WireGuard chính chủ trên App Store** (tương thích luôn `SideStore.conf`); vẫn giữ tự bật/tắt 1 chạm cho máy còn `LocalDevVPN` cũ và không ngắt nhầm WireGuard. | Phải cấu hình rời từng thành phần và không có nút xuất cấu hình tích hợp gọn ngay trong bộ quản lý 3 container. |
| **6. Cài Không Dây từ iPhone sang iPhone (`Peer-to-Peer Wi-Fi`)** | **Hoàn toàn không cần dây cáp & không cần máy tính**: Chỉ cần 2 máy iPhone bắt chung Wi-Fi, máy đã có `∞Sideload` sẽ ghép nối không dây (qua mã PIN 6 số), ký và cài thẳng `∞Sideload` kèm sẵn file ghép đôi sang iPhone thứ 2! | Hoàn toàn không có tính năng cài đặt & tạo pairing không dây từ iPhone sang iPhone. |
| **7. Cài mới & Ghép đôi không cần PC (iOS 27+ · `a-Shell mini` + WireGuard)** | Hướng dẫn cài trực tiếp trên iOS 27+ qua **[`a-Shell mini`](https://apps.apple.com/app/id1543537943)** (thay Open Minis đã bị gỡ) và **WireGuard** chính chủ, sao chép 1 chạm lệnh cài + link `Sideload.ipa` mới nhất ngay trong app! | Phải tự tìm và cài rời từng công cụ bên ngoài. |
| **8. Trình dọn dẹp Slot trực quan khi đầy 3 App** | Quét trực tiếp thiết bị qua `installation_proxy`, hiển thị danh sách các app đang chiếm slot của Apple ID và cho phép bấm **Gỡ & Cài tiếp** ngay trong 1 bảng chọn. | Chỉ báo lỗi chung chung (*Max 3 apps reached*), người dùng phải tự thoát ra màn hình chính tìm xóa mò. |
| **9. Tạo Icon Màn hình chính & Widget thông minh** | **1 chạm tạo Icon Màn hình chính** (tự động chép Deep Link + Ảnh Icon Base64 và mở thẳng Phím tắt mẫu) kèm **Widget Màn hình chính** hiển thị nhanh các ứng dụng vừa mở, trạng thái `★★★` và hạn ký. | Tạo Shortcut/WebClip thủ công nhiều bước phức tạp. |
| **10. Song ngữ Việt/Anh (`VI`/`EN`) & AI Crash Diagnostics** | Chuyển đổi **Tiếng Việt / Tiếng Anh** tức thì ngay trên thanh công cụ; tích hợp trình kiểm tra Mach-O & sao chép Crash Log 1 chạm để gửi cho AI hỗ trợ sửa lỗi. | Giao diện tiếng Anh, nhật ký lỗi kỹ thuật rời rạc khó tra cứu. |

---

## 📦 Tải Xuống Bản Phát Hành Mới Nhất (`v0.1.0-b1097`)

> 🔗 **Trang GitHub Công Khai Chính Thức (Public Repo):** <https://github.com/hongson117/InfinitySideload-releases>  
> *(Lưu ý: Luôn gửi link có hậu tố **`-releases`** ở trên cho người dùng; kho `hongson117/InfinitySideload` không có hậu tố `-releases` là kho mã nguồn nội bộ Private).*

| Gói Tải Về | Mục Đích Sử Dụng | Liên Kết Tải Trực Tiếp (Release & Mirror) |
| :--- | :--- | :--- |
| **Cấu hình WireGuard (`Loopback.conf`)** | Nạp vào app **[WireGuard chính chủ (App Store)](https://apps.apple.com/app/id1441195209)** để loopback `10.7.0.1` cục bộ **0 cần VPS** (tương thích `SideStore.conf`) | [Tải `Loopback.conf`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/Loopback.conf) |
| **Bộ cài USB Windows (`isl-windows.zip`)** | Cài lần đầu & tạo file ghép đôi trên Windows 10/11 (x64) — đã đóng sẵn `Sideload.ipa` Build `1097` | [Tải `isl-windows.zip` (Chính)](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-windows.zip) · [Link dự phòng](https://github.com/hongson117/InfinitySideload-releases/raw/main/isl-windows.zip) |
| **Bộ cài USB macOS (`isl-macos-universal.zip`)** | Cài lần đầu & tạo file ghép đôi trên macOS (Apple Silicon & Intel) — đã đóng sẵn `Sideload.ipa` Build `1097` | [Tải `isl-macos-universal.zip` (Chính)](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-macos-universal.zip) · [Link dự phòng](https://github.com/hongson117/InfinitySideload-releases/raw/main/isl-macos-universal.zip) |
| **Bộ cài USB Linux (`isl-linux-x86_64.tar.gz`)** | Cài lần đầu & tạo file ghép đôi trên Linux `x86_64` — đã đóng sẵn `Sideload.ipa` Build `1097` | [Tải `isl-linux-x86_64.tar.gz` (Chính)](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-linux-x86_64.tar.gz) · [Link dự phòng](https://github.com/hongson117/InfinitySideload-releases/raw/main/isl-linux-x86_64.tar.gz) |
| **`Sideload.ipa` (`v0.1.0-b1097` All-in-One)** | Gói IPA duy nhất (tự động cài cả **∞Sideload Chính + Phụ 1 + Phụ 2** ngay khi mở ứng dụng) | [Tải `Sideload.ipa`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/Sideload.ipa) |
| **`app-updates.json`** | Nguồn JSON kiểm tra cập nhật tự động ngay trong ứng dụng (`build 1097`) | [`app-updates.json`](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/app-updates.json) |

### Thay đổi trong build 1097 (`v0.1.0-b1097` · WireGuard cục bộ `127.0.0.1:51820` & `a-Shell mini`)

- **Tích hợp sẵn bộ phản xạ WireGuard cục bộ (`127.0.0.1:51820`, 0 cần VPS):** Tự triển khai chuẩn WireGuard `Noise_IKpsk2_25519_ChaChaPoly_BLAKE2s` ngay trong lõi Rust (`wg_loopback.rs`), tương thích hoàn toàn với `Loopback.conf` và `SideStore.conf` của `em_proxy`. Chạy 100% offline tại máy (`<1 ms`), tự khởi động khi mở app và tự gắn lại socket khi quay từ nền về foreground.
- **Xuất `Loopback.conf` 1 chạm sang WireGuard:** Trong **Cài đặt → Địa chỉ VPN loopback** và tab **Thiết bị** có sẵn nút **Xuất `Loopback.conf` vào WireGuard (0 cần VPS)** cùng dòng trạng thái xanh **`127.0.0.1:51820 · Sẵn sàng`**. *(Lưu ý: nếu máy có SideStore đang chạy nền, hãy vuốt đóng SideStore trước để nhả cổng UDP `51820`).*
- **Tinh gọn chỉ còn đúng 2 VPN theo ưu tiên `LocalDevVPN › WireGuard`:** Loại bỏ hoàn toàn `sing-box` và `Karing`; máy nào vẫn còn `LocalDevVPN` cũ vẫn hoạt động tự bật/tắt như trước, còn máy mới chỉ cần tải **[WireGuard chính chủ miễn phí trên App Store](https://apps.apple.com/app/id1441195209)**. Tuỳ chọn tự tắt VPN chỉ áp dụng cho `LocalDevVPN` và không ngắt nhầm WireGuard.
- **Chuyển hướng dẫn cài không cần PC (iOS 27+) từ Open Minis sang `a-Shell mini`:** Do Apple đã gỡ Open Minis khỏi App Store, mục cài không cần PC trong app chuyển sang dùng **[`a-Shell mini`](https://apps.apple.com/app/id1543537943)** + `siboot` kèm nút sao chép 1 chạm lệnh chạy và link `Sideload.ipa` mới nhất.
- **Đồng bộ trọn bộ cài USB `b1097` (Windows / macOS Universal / Linux `x86_64`) & danh sách Anisette v3 mới (`1094`–`1097`):** Đã cập nhật 5 máy chủ Anisette v3 hoạt động ổn định và tự động thử lại khi gặp phiên cũ.

### Thay đổi trong build 1076 (`v0.1.0-b1076` · Hợp nhất nhánh `main`)

- **Bộ cài mồi 1 lệnh không cần máy tính trên iOS 27+ (`isl-boot` cho Open Minis):** Cài trực tiếp **∞Sideload** lên iPhone/iPad mới tinh chỉ với 1 dòng lệnh trong ứng dụng **Open Minis** (`1.16+`) kèm **LocalDevVPN**, có giao diện Web tiếng Việt trực quan (`127.0.0.1`), tự ghép nối iOS 27, hỗ trợ ký bằng cả **Apple ID cá nhân** lẫn **Chứng chỉ mua (`.p12` + `.mobileprovision`)** và tự động chép sẵn `pairing.plist` + khóa ký/chứng chỉ vào bên trong ứng dụng.
- **Nâng cấp Tự ghép nối iOS 27, LocalDevVPN & Liên kết 1-chạm bên trong ứng dụng:** Lưu cố định định danh máy chủ `host_alt_irk` và cặp khóa Ed25519 qua các lần ghép nối lại; giữ tiến trình nền bằng âm thanh tĩnh `mixWithOthers` + thông báo mã PIN 6 số ưu tiên cao (`timeSensitive`); tự chuẩn hóa địa chỉ `LocalDevVPN` (`/32`, `10.7.1.1` → `10.7.0.1`); hỗ trợ liên kết `isideload://install?url=...` để tải IPA 1 chạm vào Container hoặc ký cài trực tiếp.
- **Khóa cố định ứng dụng Widget theo quyền người dùng & tinh gọn menu (`1075`):** Khi chọn *Ghim cố định làm Widget & đồng bộ ngay*, ứng dụng được đánh dấu ưu tiên cao nhất (`user_selected = YES`), tuyệt đối không bị ghi đè khi mở hoặc chuẩn bị ứng dụng khác; lược bỏ các mục trùng lặp trong menu `⋯`.
- **Hoàn thiện Ký Chứng Chỉ Mua (`.p12` + 1 file `.mobileprovision`), VPN Extension & Tương thích iOS 27.2 (`1071`–`1074`):** Hỗ trợ chứng chỉ `.p12` mã hóa legacy OpenSSL RC2/3DES kèm gói chỉ có 1 file `.mobileprovision`, hỗ trợ ký cài ứng dụng có `PacketTunnel` VPN Extension (như Shadowrocket), tùy chọn giữ Tweak đi kèm IPA, sửa lỗi văng `BackgroundAssets` trên iOS 27.2 (như *The Piano*) và bổ sung công cụ thu thập Crash Log `.ips` 3 tầng.

### Thay đổi trong build 1069 (`v0.1.0-b1069`)

- **Sửa lỗi kẹt / đơ màn hình logo X (`com.atebits.Tweetie2` 12.14+ / NeoFreeBird / `BHTwitter`):** Bổ sung lớp ảo hóa `UserNotifications` (`SICUserNotificationsVirtualization`) gỡ cổng chờ quyền thông báo (`NotDetermined -> Denied` & chuẩn hóa callback `requestAuthorizationWithOptions:`), giúp X vượt qua màn hình khởi động mượt mà trong container mà không cần cài lại IPA.
- **Tương thích sâu `BHTwitter` / `NeoFreeBird` & tự động cách ly dylib bypass sideload xung đột:** Thiết lập môi trường container tương thích cho X (`new_inapp_webview = NO`) và tự động cách ly các dylib bypass sideload liên kết yếu (`zxPluginsInject.dylib`, `sideloadKeychainFix.dylib`) ngay khi khởi động trong khi vẫn bảo toàn `CydiaSubstrate` và `BHTwitter.dylib`.
- **Hợp nhất lên nhánh chính (`main`) & đồng bộ bộ cài USB:** Hợp nhất toàn bộ cải tiến từ `1066`–`1069` vào nhánh `main` (`66260d1`), đồng bộ bộ cài USB Windows (`isl-windows.zip`) và macOS Universal (`isl-macos-universal.zip`) kèm sẵn `Sideload.ipa` Build 1069.

### Thay đổi trong build 1068 (`v0.1.0-b1068`)

- **Gia hạn nhanh không cần cài lại (`misagent` fast profile refresh):** Khi không có thay đổi nhị phân/entitlement, bấm **Làm mới / Gia hạn** chỉ cấp provisioning profile 7 ngày mới trực tiếp qua `misagent` mà không phải ký lại hay đóng app (tự động chuyển sang ký đầy đủ nếu phát hiện bất kỳ sai khác nào).
- **Ảo hóa `UniformTypeIdentifiers` (`UTType`) cho ứng dụng khách:** Nạp các định nghĩa `UTExportedTypeDeclarations`, `UTImportedTypeDeclarations` và `CFBundleDocumentTypes` từ `Info.plist` của ứng dụng khách vào runtime `UTType`, sửa triệt để lỗi văng khi khởi động trên **Bazaart 27.0.8** (`public.woff`, `public.woff2`, `me.bazaart.project`) và các ứng dụng dùng UTI tùy biến (người dùng chỉ cần cập nhật `∞Sideload` lên 1068, không cần *Chuẩn bị lại* app đã nhập).
- **Hướng dẫn chuyển chứng chỉ ngay trong app & bộ cài USB:** Giải thích rõ cơ chế Apple ID miễn phí (1 chứng chỉ / 10 App ID / 3 app) ngay trên màn hình thu hồi chứng chỉ khi xuất hiện `iSideload Windows` / `iSideload macOS`, và sửa kiểm tra build mục tiêu của `Phụ 1 / Phụ 2` khi cập nhật trong ứng dụng.

### Thay đổi trong build 1066 (`v0.1.0-b1066`)

- Đồng bộ trọn bộ **Ứng dụng iOS (`Sideload.ipa`, `SideloadRunner1.ipa`, `SideloadRunner2.ipa`)** và **Bộ cài USB Windows (`isl-windows.zip`) + macOS Universal (`isl-macos-universal.zip`)** từ nhánh ổn định chuẩn (`b2d115c`).
- Kiến trúc **Thuần 2 / 3 Container** (mặc định 3 Container `★★★`) kèm trình gỡ ứng dụng sideload ngoài luồng 1 chạm.
- Tương thích sâu No-JIT GOT Rebinding (`SICHookSafety`), ảo hóa Keychain/SecKey, StoreKit & Crash-Guard cho các IPA thương mại/tweak (BeautyPlus, Oxford Dictionary, InShot, Instagram, YouTube...).
- Cả hai gói `isl-windows.zip` và `isl-macos-universal.zip` đều đóng kèm trực tiếp `Sideload.ipa` Build 1066 đã kiểm chứng SHA-256 (`BUILD-SOURCE.json` & `INSTALLER-BUILD.json`).

### Thay đổi trong build 1049

- Sửa lỗi container đọc mất thông báo lỗi của bộ nạp thư viện, khiến Flutter có thể nhận handle rỗng thay vì thử thư viện dự phòng. Chuỗi lỗi này được ghi nhận khi Dictionary/Oxford 16.8.1 khởi động SQLite.
- Giữ nguyên cơ chế chọn thư viện của ứng dụng; không thay SQLite hoặc thêm alias riêng cho Oxford.
- Kiểm thử native macOS tái hiện lỗi 1048 và xác nhận bản sửa giữ lỗi, thử được thư viện dự phòng, hỗ trợ các dạng đường dẫn và giữ lỗi riêng theo thread. Ngày 2026-11-10, người dùng xác nhận Oxford 16.8.1 đã qua màn hình khởi động và có thể đóng màn hình chọn gói để vào giao diện chính trên 1049. Tính năng tải dữ liệu và hành vi quảng cáo vẫn đang được kiểm tra; chưa xác nhận đầy đủ chức năng của bản IPA.
- App chính và hai runner cùng build 1049. **Bộ cài USB Windows/macOS vẫn là gói 1048**, không build lại trong lần phát hành này; người đã cài dùng mục cập nhật trong app để lên 1049.

### Thay đổi trong build 1048

- Bộ tải GitHub API dự phòng cho cập nhật app và tải IPA từ nguồn, giữ kiểm tra tính toàn vẹn của bản cập nhật.
- Widget **Mở Instagram** riêng cho Màn hình chính/Màn hình khóa; giữ lựa chọn widget Lịch khi chuẩn bị Instagram.
- Sửa chuẩn bị ExtensionKit, đường Swift của Instagram/Sparkle và tương thích Substrate cũ trong Timemark 4.0.76.
- Sau cập nhật từ bản cũ, chọn **Chuẩn bị lại** cho Instagram và Timemark. Người dùng đã xác nhận hai app mở được, AppTesters tải/nhập được và widget mở đúng Instagram trên 1047; 1048 bổ sung việc giữ lựa chọn widget Lịch.
- Bộ cài Windows/macOS đóng kèm IPA 1048; BUILD-SOURCE.json và INSTALLER-BUILD.json ghi rõ phiên bản, nguồn app và nguồn bộ cài.

---

## 🤖 Phần 1: Giao Thức Thực Thi Dành Cho AI Agent (AI Execution Playbook)

Tài liệu này hỗ trợ cả **AI trò chuyện hướng dẫn trên điện thoại** (ChatGPT, Gemini, Claude, Grok, AI trong Open Minis) lẫn **AI Agent thực thi trực tiếp trên máy tính** (Codex, Claude Code, Antigravity, Cursor):

### Nhánh 1A — Người dùng không có máy tính (Cài trực tiếp trên iPhone/iPad chạy iOS 27+ qua `a-Shell mini` + WireGuard)
> *(Lưu ý: `Open Minis` và `LocalDevVPN` đã bị Apple gỡ khỏi App Store từ tháng 12/2026; máy nào đã cài sẵn Open Minis từ trước vẫn dùng được `OPEN-MINIS.md`, còn máy mới dùng quy trình `a-Shell mini` + `WireGuard` dưới đây).*
- **Quy tắc cho AI khi hướng dẫn Nhánh 1A:**
  1. Xác nhận máy đang chạy **iOS / iPadOS 27.0+** (nếu iOS `17.4 – 26.x`, chuyển sang Nhánh 1B dùng cáp USB 1 lần hoặc cài không dây từ một chiếc iPhone đã có `∞Sideload`).
  2. Hướng dẫn tải miễn phí [**a-Shell mini**](https://apps.apple.com/app/id1543537943) và [**WireGuard**](https://apps.apple.com/app/id1441195209) từ App Store, bật *Chế độ nhà phát triển* và Wi-Fi.
  3. Mở *a-Shell mini*, dán lệnh khởi chạy `siboot`:
     ```sh
     curl -fsSL https://raw.githubusercontent.com/FrizzleM/siboot/main/ashell/install.sh | sh
     ```
  4. Làm theo hướng dẫn trên trang web trong `a-Shell mini` để nạp `Loopback.conf` vào WireGuard & tự ghép nối iOS 27+, sau đó chọn **Install → Any IPA / Link** và dán link chính thức:
     ```text
     https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/Sideload.ipa
     ```

### Nhánh 1B — AI Agent chạy trên máy tính của người dùng (Windows hoặc macOS qua cáp USB)
Nếu bạn là một **AI Agent** đang chạy trên máy tính của người dùng (Windows hoặc macOS) và được yêu cầu *"Cài ∞Sideload vào iPhone cho tôi"* hoặc *"Sửa lỗi ghép đôi / cập nhật ∞Sideload"*, hãy thực hiện chính xác theo quy trình tự động dưới đây:

### Bước 1. Kiểm tra Hệ điều hành & Môi trường kết nối USB
1. **Trên Windows (PowerShell):**
   - Kiểm tra dịch vụ Apple USB (`Apple Mobile Device Service`):
     ```powershell
     Get-Service -Name "Apple Mobile Device Service" -ErrorAction SilentlyContinue
     ```
   - Nếu dịch vụ chưa tồn tại hoặc không chạy (`Stopped`), hướng dẫn hoặc chạy lệnh cài đặt **Apple Devices** từ Microsoft Store hoặc **iTunes** bản EXE chính thức của Apple (không dùng bản iTunes thiếu driver), sau đó khởi động dịch vụ:
     ```powershell
     Start-Service "Apple Mobile Device Service"
     ```
2. **Trên macOS (Terminal):**
   - Hệ thống đã có sẵn `usbmuxd`. Chỉ cần yêu cầu người dùng cắm cáp USB, mở khóa màn hình iPhone và bấm **Trust (Tin cậy)** trong Finder và trên màn hình iPhone.

### Bước 2. Tải & Giải nén Bộ cài USB mới nhất
- **Trên Windows (PowerShell):**
  ```powershell
  $workDir = "$env:TEMP\InfinitySideload-Installer"
  New-Item -ItemType Directory -Force -Path $workDir | Out-Null
  Invoke-WebRequest -Uri "https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-windows.zip" -OutFile "$workDir\isl-windows.zip"
  Expand-Archive -Path "$workDir\isl-windows.zip" -DestinationPath $workDir -Force
  Set-Location "$workDir\isl-windows"
  ```
- **Trên macOS (zsh/bash):**
  ```bash
  WORK_DIR="/tmp/InfinitySideload-Installer"
  mkdir -p "$WORK_DIR"
  curl -fL "https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-macos-universal.zip" -o "$WORK_DIR/isl-macos-universal.zip"
  unzip -o "$WORK_DIR/isl-macos-universal.zip" -d "$WORK_DIR"
  cd "$WORK_DIR/iSideload-macOS"
  xattr -cr . 2>/dev/null || true
  chmod +x Cai-iSideload.command isl-mac
  ```

### Bước 3. Kiểm tra nhận diện iPhone qua cáp USB
- Chạy lệnh kiểm tra tự động:
  - **Windows:** `.\isl-cli.exe --self-test` và `.\isl-cli.exe --list-devices`
  - **macOS:** `./isl-mac --self-test` và `./isl-mac --list-devices`
- **Nếu chưa thấy thiết bị:** Nhắc người dùng:
  1. Đổi sang cáp USB có truyền dữ liệu (không dùng cáp chỉ sạc).
  2. Mở khóa màn hình iPhone, bấm **Tin cậy (Trust This Computer)** và nhập mật mã khóa máy.

### Bước 4. Thực thi Cài đặt hoặc Sửa Ghép Đôi
- **Trường hợp A — Cài mới từ đầu (Ký, cài `Sideload.ipa` + Tự động tạo & nạp file Remote Pairing):**
  - Vì bước đăng nhập Apple ID cần người dùng nhập mật khẩu và mã 2FA trực tiếp, AI hãy mở cửa sổ tương tác cho người dùng hoặc chạy trực tiếp:
    - **Windows:** `Start-Process cmd.exe -ArgumentList "/c Cai-iSideload.bat" -WorkingDirectory (Get-Location)` (hoặc chạy `.\isl-cli.exe .\Sideload.ipa`)
    - **macOS:** `open ./Cai-iSideload.command` (hoặc chạy `./isl-mac ./Sideload.ipa`)
- **Trường hợp B — iPhone đã cài sẵn ∞Sideload, chỉ cần tạo lại / nạp lại file ghép đôi (`pairing.plist`):**
  - Không cần mật khẩu Apple ID! AI có thể chạy trực tiếp:
    - **Windows:** `.\isl-cli.exe --pair-only`
    - **macOS:** `./isl-mac --pair-only`
  - **Lưu ý quan trọng khi chạy `--pair-only`:** Yêu cầu người dùng **mở khóa màn hình iPhone** và **vuốt đóng hẳn ứng dụng ∞Sideload** khỏi đa nhiệm trong lúc công cụ tạo và chép file ghép nối vào thư mục `Documents/Storage/pairing.plist` của ứng dụng.

### Bước 5. Danh mục xử lý lỗi nhanh cho AI (Troubleshooting Matrix)
| Triệu chứng / Mã lỗi | Nguyên nhân gốc | Hành động AI cần thực hiện / Hướng dẫn người dùng |
| :--- | :--- | :--- |
| `-22406` | Sai email Apple ID hoặc mật khẩu | Yêu cầu người dùng kiểm tra lại mật khẩu Apple ID (không dùng mật khẩu ứng dụng App-Specific Password). |
| `-80045` / `-45025` / `anisette` | Máy chủ Anisette đang bận hoặc bị Apple từ chối | Để trống ô Anisette URL trong Cài đặt để app tự động xoay vòng qua 4 máy chủ (`ani.jkcoxson.com` → `mac-ani.jkcoxson.com` → `ani.npeg.us` → `ani.sidestore.io`). |
| `0xe8008015` / `0xe800801c` / `ApplicationVerificationFailed` | Chưa bật Developer Mode hoặc lỗi chữ ký | Vào **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển (Developer Mode)** → Bật → Khởi động lại iPhone → Bấm **Bật (Turn On)** và nhập mật mã. |
| `Untrusted Developer` (Nhà phát triển chưa được tin cậy) | Chưa tin cậy chứng chỉ Apple ID | Vào **Cài đặt → Cài đặt chung → VPN & Quản lý thiết bị** → Chọn email Apple ID dưới mục *Ứng dụng nhà phát triển* → Bấm **Tin cậy**. |
| `MAXIMUM DEVELOPMENT CERTIFICATES REACHED` / `7460` (`iSideload Windows` / `iSideload macOS`) | Apple ID miễn phí có 10 App ID / 7 ngày nhưng **chỉ giới hạn tối đa 1 chứng chỉ phát triển** tại một thời điểm. Bộ cài PC/Mac vừa dùng suất đó để cài app vào iPhone/iPad và giữ khóa riêng trên máy tính. | **Nên thu hồi (`Revoke`)** để chuyển chứng chỉ về iPhone/iPad:<br>1. **Khuyên dùng:** Bấm **Cancel** → vào **Cài đặt → Gia hạn ∞Sideload (`Renew ∞Sideload`)** → tích chọn **`iSideload Windows`** / **`iSideload macOS`** → bấm **Thu hồi và ký tiếp** (cài Phụ 1/2 và tự ký lại cả bản Chính trong 1 lượt).<br>2. Nếu đã thu hồi ngay lúc cài **Phụ 1**: **đừng đóng hẳn app vội**, hãy vào ngay **Cài đặt → Gia hạn ∞Sideload** để ký đè bản Chính sang chứng chỉ mới.<br>3. Mỗi iPhone/iPad nên dùng **1 Apple ID miễn phí riêng**. |
| `Không thấy thiết bị qua VPN loopback (10.7.0.1)` | Chưa bật WireGuard (`Loopback.conf`) / LocalDevVPN, cổng `51820` đang bị SideStore chiếm, hoặc file ghép đôi hết hiệu lực | 1. Tải **[WireGuard chính chủ (App Store)](https://apps.apple.com/app/id1441195209)** → trong ∞Sideload bấm **Xuất `Loopback.conf` vào WireGuard (0 cần VPS)** → bật công tắc `Loopback` (hoặc bật **LocalDevVPN** nếu máy còn cài sẵn).<br>2. Nếu có **SideStore** chạy nền, vuốt đóng SideStore trước để nhả cổng `127.0.0.1:51820`.<br>3. Nếu vẫn báo lỗi `pair-verify`: chạy `--pair-only` qua cáp USB (chế độ 2 / 4). |
| Chỉ hiện `★★` (2 sao), chưa lên `★★★` (3 sao) | Tài khoản miễn phí chạm trần 3 app sideload trên thiết bị, hoặc thiếu 1 Runner | Bấm vào nút **`★★`** ở góc trên bên phải tab **Ứng dụng**:<br>- Nếu thiếu Runner, app sẽ tự ký và cài bổ sung.<br>- Nếu đầy 3 slot của tài khoản miễn phí, bảng **Dọn dẹp Slot** sẽ hiện ra để gỡ bớt 1 app ngoài và cài ngay `∞Sideload 2`. |

---

## 💻 Phần 2: Hướng Dẫn Cài Đặt Chi Tiết Cho Người Dùng (4 Phương Thức)

### Phương Thức 1 (Mới — Không Cần Máy Tính): Cài Trực Tiếp Ngay Trên iPhone / iPad Qua Open Minis (iOS / iPadOS 27+)

![Hướng dẫn cài đặt ∞Sideload 1 lệnh qua Open Minis](https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/assets/open-minis-install.jpg)

> 💡 **Bạn muốn có AI cầm tay chỉ việc từng bước?** Mở ChatGPT / Gemini / Claude trên điện thoại và dán câu này vào:  
> `Đọc https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/OPEN-MINIS.md và hướng dẫn tôi cài ∞Sideload từng bước một.`  
> *(Xem bản hướng dẫn đầy đủ & bảng xử lý lỗi tại [**`OPEN-MINIS.md`**](OPEN-MINIS.md)).*

1. **Chuẩn bị (iOS / iPadOS 27.0+):** Bật **Chế độ nhà phát triển** (*Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển*), bật **Wi-Fi** (tạm tắt VPN), rồi tải miễn phí 2 ứng dụng trên App Store: [**Open Minis (1.16+)**](https://apps.apple.com/app/id6759188481) và [**LocalDevVPN**](https://apps.apple.com/app/id6755608044).
2. **Chạy 1 lệnh duy nhất trong Open Minis:** Mở **Open Minis** → bấm biểu tượng **Terminal (`>_`)** góc trên phải → chọn **Shell Terminal**, dán đầy đủ dòng lệnh sau (có cả `| sh` ở cuối) rồi nhấn **Enter**:
   ```sh
   wget -qO- https://raw.githubusercontent.com/hongson117/InfinitySideload-releases/main/install.sh | sh
   ```
3. **Tự ghép nối ngay trên máy:** Trên bảng giao diện **∞Sideload Bootstrap** bật lên (nếu lỡ vuốt đóng thì nhấn `Enter` trong Terminal để mở lại):
   - Bấm **Bắt đầu ghép nối** (để nguyên khung phát âm thanh nhỏ chạy nền).
   - Mở **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển** → kéo xuống dưới cùng chạm vào **`Ghép nối với InfinitySideload`** (`Pair with InfinitySideload`) → nhập mật mã khóa máy và **mã PIN 6 chữ số** hiện trên thông báo.
4. **Bật LocalDevVPN & Ký cài đặt:** Quay lại Open Minis bấm **Mở LocalDevVPN** → bật **Connect** → quay lại bấm **Tiếp tục**, sau đó chọn **Apple ID cá nhân** (7 ngày / 1 năm) hoặc **Chứng chỉ mua (`.p12` + `.mobileprovision`)** để cài thẳng **∞Sideload** kèm sẵn file ghép nối ra màn hình chính!

---

### Phương Thức 2: Cài Đặt Từ Laptop / PC Windows (Qua Cáp USB — Mọi bản iOS 17.4+ & iOS 27)

#### Bước 1: Chuẩn bị trên Windows
1. Cài đặt **Apple Devices** (từ Microsoft Store) hoặc **iTunes** bản chính thức từ trang chủ Apple để máy tính có đầy đủ Driver USB và dịch vụ `Apple Mobile Device Service`.
2. Tải gói **[`isl-windows.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-windows.zip)**.
3. Nhấn chuột phải vào `isl-windows.zip` → chọn **Extract All (Giải nén tất cả)** ra một thư mục riêng (ví dụ `C:\InfinitySideload`). **Tuyệt đối không** bấm chạy trực tiếp bên trong cửa sổ xem trước file ZIP.

#### Bước 2: Kết nối iPhone & Chạy Bộ Cài
1. Cắm iPhone vào máy tính bằng cáp USB truyền dữ liệu, mở khóa màn hình iPhone, bấm **Tin cậy (Trust)** và nhập mật mã iPhone.
2. Mở thư mục vừa giải nén, nhấp đúp vào **`Cai-iSideload.bat`**:
   - Nhấn phím **`1`** (Tiếng Việt) hoặc **`3`** (English) để **Cài từ đầu (Ký, cài ∞Sideload & tự thiết lập Remote Pairing)**.
   - *(Nếu máy đã có sẵn ∞Sideload và chỉ muốn sửa lỗi kết nối ghép đôi, nhấn phím **`2`** hoặc **`4`**).*
3. Nhập **Apple ID** (email) và **Mật khẩu** (mật khẩu sẽ được ẩn hoàn toàn khi gõ để bảo mật), sau đó nhập **mã xác thực 2 yếu tố (2FA)** gồm 6 chữ số hiện trên điện thoại.

#### Bước 3: Bật Chế độ nhà phát triển & Hoàn tất Ghép đôi
1. Công cụ sẽ tự động ký và cài **∞Sideload** vào iPhone.
2. Nếu iPhone chưa bật **Chế độ nhà phát triển (Developer Mode)**:
   - Trên iPhone, vào **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển (Developer Mode)** → gạt **Bật** → khởi động lại iPhone → bấm **Bật (Turn On)** trên thông báo hiện ra và nhập mật mã.
   - Sau đó nhấn **Enter** trên cửa sổ máy tính để tiếp tục.
3. **Giữ màn hình iPhone mở khóa** và **đóng hẳn app ∞Sideload** (nếu đang mở) trong vài giây để công cụ tự động tạo và chép file **Remote Pairing (`pairing.plist`)** vào bên trong ứng dụng.

#### Bước 4: Tin cậy Chứng chỉ & Thiết lập WireGuard Loopback (0 cần VPS) trên iPhone
1. Trên iPhone, vào **Cài đặt → Cài đặt chung → VPN & Quản lý thiết bị** → chạm vào tên tài khoản Apple ID của bạn → bấm **Tin cậy (Trust)**.
2. Mở App Store, tải ứng dụng miễn phí **[WireGuard](https://apps.apple.com/app/id1441195209)** (iOS 15+). *(Nếu máy vẫn còn cài sẵn **LocalDevVPN** từ trước thì vẫn dùng bình thường theo ưu tiên `LocalDevVPN › WireGuard`).*
3. Mở **∞Sideload** trên iPhone → vào **Cài đặt → Địa chỉ VPN loopback** (kiểm tra dòng xanh **`WireGuard cục bộ: 127.0.0.1:51820 · Sẵn sàng`**) → bấm **Xuất `Loopback.conf` vào WireGuard (0 cần VPS)** → chọn biểu tượng **WireGuard → Lưu** → bật công tắc `Loopback` trong WireGuard rồi quay lại **∞Sideload**:
   - Ngay lần mở đầu tiên, **∞Sideload** sẽ tự động kiểm tra và cài thêm các Container phụ (**`∞Sideload 1`** và **`∞Sideload 2`**) để nâng tổng số Container lên **`★★★` (3 sao)**.
   - Từ thời điểm này trở đi, **bạn không bao giờ cần dùng đến máy tính nữa!**

> ⚠️ **Quan trọng khi dùng Apple ID miễn phí — Bảng báo `MAXIMUM DEVELOPMENT CERTIFICATES REACHED` (thu hồi `iSideload Windows` / `iSideload macOS`):**
> - **Vì sao mới cài, còn nhiều App ID mà vẫn báo hết chứng chỉ?** Apple tách riêng hạn mức **10 App ID / 7 ngày & 3 app đang chạy** với giới hạn cứng **tối đa 1 Chứng chỉ phát triển (`Development Certificate`)** cho mỗi Apple ID miễn phí. Lúc cài qua USB, Windows/Mac đã dùng 1 suất đó (`iSideload Windows` / `iSideload macOS`, khóa riêng nằm trên PC), nên lần đầu tự ký trên iPhone/iPad cần **Thu hồi (`Revoke`)** chứng chỉ tạm của máy tính để cấp chứng chỉ nằm ngay trên iPhone/iPad.
> - **Cách làm an toàn (để bản Chính không mất chữ ký):**
>   1. **Cách gọn nhất (khuyên dùng):** Bấm **Cancel** ở bảng chứng chỉ → vào tab **Cài đặt (`Settings`) → Gia hạn ∞Sideload (`Renew ∞Sideload`)** → tích chọn **`iSideload Windows`** (hoặc **`iSideload macOS`**) → bấm **Thu hồi và ký tiếp (`Revoke & Continue Signing`)** → xác nhận. App sẽ tạo chứng chỉ của iPhone/iPad, cài đủ **Phụ 1 + Phụ 2** và **tự ký đè lại luôn bản Chính** sang chứng chỉ mới.
>   2. **Nếu đã bấm `Revoke & Continue Signing` lúc cài Phụ 1:** **đừng vuốt đóng app vội**, hãy vào ngay tab **Cài đặt → Gia hạn ∞Sideload (`Renew ∞Sideload`)** để ký lại bản Chính sang chứng chỉ mới.
> - **Dùng nhiều máy (iPhone + iPad):** Mỗi thiết bị tự ký độc lập nên dùng **1 Apple ID miễn phí riêng** để không vô tình thu hồi chứng chỉ của máy còn lại.

---

### Phương Thức 3: Cài Đặt Từ MacBook / macOS (Qua Cáp USB — Mọi bản iOS 17.4+ & iOS 27)

#### Bước 1: Chuẩn bị trên macOS (Hỗ trợ cả chip Apple Silicon M1–M4 & Intel)
1. Tải gói **[`isl-macos-universal.zip`](https://github.com/hongson117/InfinitySideload-releases/releases/latest/download/isl-macos-universal.zip)** và giải nén ra thư mục `Downloads` (sẽ tạo ra thư mục `iSideload-macOS`).
2. Cắm iPhone vào máy Mac qua cáp USB, mở khóa màn hình iPhone.
3. Mở **Finder**, chọn tên iPhone ở thanh bên trái → bấm **Trust (Tin cậy)** trên Mac và bấm **Tin cậy** trên iPhone, sau đó nhập mật mã iPhone.

#### Bước 2: Mở Bộ Cài `Cai-iSideload.command`
1. Nhấp đúp vào file **`Cai-iSideload.command`** bên trong thư mục `iSideload-macOS`.
   - *Mẹo xử lý nhanh nếu macOS Gatekeeper hỏi xác nhận bảo mật:* Mở **Terminal**, gõ lệnh sau rồi nhấn Enter:
     ```bash
     xattr -cr ~/Downloads/iSideload-macOS && open ~/Downloads/iSideload-macOS/Cai-iSideload.command
     ```
     *(Hoặc vào **System Settings → Privacy & Security** → kéo xuống dưới bấm **Open Anyway**).*
2. Trong cửa sổ Terminal hiện ra:
   - Chọn **`1`** (Tiếng Việt) hoặc **`3`** (English) để **Cài mới từ đầu + Tự động ghép đôi**.
   - Chọn **`2`** (Tiếng Việt) hoặc **`4`** (English) nếu chỉ muốn **Sửa file ghép đôi** mà không cần đăng nhập lại Apple ID.
3. Nhập Apple ID, mật khẩu và mã 2FA.
4. Giữ iPhone mở khóa để công cụ hoàn tất nạp file Remote Pairing → Tin cậy chứng chỉ trong **Cài đặt → Cài đặt chung → VPN & Quản lý thiết bị** → Bật **LocalDevVPN** và mở **∞Sideload**. *(Lần đầu tự ký trên iPhone/iPad nếu thấy bảng báo hết chứng chỉ và hiện `iSideload macOS`, xem hướng dẫn thu hồi an toàn ngay ở ghi chú mục Windows Bước 4 bên trên).*

---

### Phương Thức 4: Cài Đặt Từ Một iPhone Khác Đã Có Sẵn ∞Sideload (Peer-to-Peer Wi-Fi — Không Cần Máy Tính)

Nếu bạn (hoặc người thân/bạn bè) đã có một chiếc iPhone cài sẵn **∞Sideload** (gọi là **Máy hỗ trợ**), bạn có thể cài **∞Sideload** sang chiếc iPhone thứ hai (gọi là **Máy nhận**, chạy iOS/iPadOS 27 trở lên) chỉ bằng mạng Wi-Fi chung mà **không cần bất kỳ máy tính nào**:

#### Bước 1: Chuẩn bị trên 2 máy iPhone
1. Kết nối cả **Máy hỗ trợ** và **Máy nhận** vào **cùng một mạng Wi-Fi** (tắt VPN trên cả 2 máy trong lúc ghép nối để không chặn mạng nội bộ LAN).
2. Trên **Máy nhận**: đảm bảo đã bật **Chế độ nhà phát triển** (**Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển**) và giữ màn hình luôn mở khóa.

#### Bước 2: Ghép nối không dây giữa 2 iPhone
1. Trên **Máy hỗ trợ**: mở **∞Sideload** → vào tab **Cài đặt** → chọn **Cài cho iPhone khác** (`Install on Another iPhone`).
2. Bấm nút **Ghép nối iPhone mới (`+`)** → màn hình sẽ hiện tên dịch vụ (ví dụ `iContainer-...`) và trạng thái *"Đang chờ máy nhận…"*.
3. Trên **Máy nhận**: mở **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ nhà phát triển → Thiết bị khác (Other Devices)** → chạm vào tên hiện ra và nhập **mã PIN 6 chữ số** đang hiển thị trên màn hình **Máy hỗ trợ**.

#### Bước 3: Chọn phương thức ký & Cài đặt sang Máy nhận
Ngay khi ghép nối thành công, thông tin của **Máy nhận** (Tên máy, Model, IP Wi-Fi, UDID) sẽ hiện ra trên **Máy hỗ trợ**. Bạn có 2 lựa chọn:
- **Lựa chọn A — Ký trực tiếp bằng Apple ID của người nhận (Khuyên dùng):**
  - Giữ tắt nút *"Cài tạm bằng tài khoản máy hỗ trợ"*.
  - Nhập trực tiếp **Apple ID** và **Mật khẩu** của người nhận vào ô *"Mật khẩu · chỉ dùng cho lượt cài này"* (mật khẩu này **không lưu** vào Keychain hay danh sách tài khoản của Máy hỗ trợ).
  - Bấm **Cài ∞Sideload lên máy này** → nhập mã 2FA của người nhận nếu được hỏi.
  - **Ưu điểm:** Máy hỗ trợ sẽ tự động đóng gói `∞Sideload`, ký bằng chính Apple ID của người nhận, cài đặt qua Wi-Fi và **tự động truyền luôn cả khóa ký + file ghép nối (`pairing.plist`) sang Máy nhận**!
- **Lựa chọn B — Cài tạm bằng tài khoản của Máy hỗ trợ (Bootstrap):**
  - Bật tuỳ chọn *"Cài tạm bằng tài khoản máy hỗ trợ"* và chọn tài khoản của bạn để cài bản khởi tạo sang Máy nhận (khóa ký riêng của bạn **không** bị chuyển sang Máy nhận).
  - Sau khi cài xong, người nhận mở ∞Sideload trên máy họ, đăng nhập Apple ID riêng ở tab **Tài khoản** và bấm **Thiết lập ∞Sideload bằng tài khoản này** để chuyển sang bản cá nhân.

#### Bước 4: Hoàn tất trên Máy nhận
1. Trên **Máy nhận**: vào **Cài đặt → Cài đặt chung → VPN & Quản lý thiết bị** → Tin cậy chứng chỉ nhà phát triển.
2. Tải **LocalDevVPN** từ App Store, bật VPN.
3. Mở **∞Sideload** trên Máy nhận → vào tab **Tài khoản** đăng nhập đúng Apple ID đã dùng để ký ở Bước 3.
4. Bấm vào biểu tượng **`★`** (hoặc **`★★`**) ở góc trên bên phải tab **Ứng dụng** để cài đủ bộ **`★★★` (`∞Sideload 1` & `∞Sideload 2`)**.

---

## ⭐ Phần 3: Cơ Chế Đa Container (`★` / `★★` / `★★★`) & Quản Lý Slot

Một ứng dụng iOS thông thường chỉ chạy được 1 tiến trình chính tại một thời điểm. **∞Sideload** giải quyết triệt để giới hạn này bằng kiến trúc **3 Container độc lập (Adaptive 2–3 Containers)**:
- **`★` (`∞Sideload` Chính):** Quản lý thư viện IPA, ký số, gia hạn tự động, cài đặt Widget và chạy ứng dụng khách khi cần.
- **`★★` (Thêm `∞Sideload 1` — Phụ 1):** Cho phép mở ứng dụng khách trong một tiến trình riêng biệt.
- **`★★★` (Thêm cả `∞Sideload 1` & `∞Sideload 2` — Phụ 1 & Phụ 2):** Cho phép giữ **2 ứng dụng khách chạy song song trong RAM cùng lúc** (ví dụ: vừa nghe nhạc nền trên YouTube/Spotify ở Phụ 1, vừa chơi game hoặc lướt mạng xã hội ở Phụ 2 mà không bao giờ bị tải lại từ đầu).

### Cách kiểm tra & nâng cấp lên đủ `★★★`:
- Nhìn vào góc trên bên phải của tab **Ứng dụng**:
  - Nếu đang hiện **`★`** hoặc **`★★`**, bạn chỉ cần **chạm trực tiếp vào chữ `★` / `★★` đó**:
    - Ứng dụng sẽ tự động bật LocalDevVPN (nếu cần), quét danh sách Bundle ID thực tế đang cài trên máy để chống trùng lặp, và cài bổ sung **`∞Sideload 1`** hoặc **`∞Sideload 2`** còn thiếu.
    - Nếu tài khoản Apple ID miễn phí của bạn đang bị đầy giới hạn 3 ứng dụng của iOS (do trước đó có cài app sideload bên ngoài), một bảng **Dọn dẹp Slot (Slot Cleanup)** sẽ tự động hiện ra liệt kê các ứng dụng đang chiếm chỗ để bạn bấm gỡ 1 chạm và cài ngay `∞Sideload 2`.

---

## 📱 Phần 4: Hướng Dẫn Thêm Icon Ứng Dụng Ra Màn Hình Chính (Add to Home Screen)

*(Thiết kế kết hợp giữa quy trình chuẩn của [LiveContainer GitHub](https://github.com/LiveContainer/LiveContainer) và công nghệ tự động hóa `INUIAddVoiceShortcut` + `AppIntents` độc quyền của **∞Sideload**)*

Sau khi bạn thêm một file IPA vào tab **Ứng dụng** và bấm **Chuẩn bị (Prepare)** (hoặc chọn **Chuẩn bị & tạo icon** ngay lúc mới thêm IPA), bạn có thể đưa biểu tượng của ứng dụng đó ra ngoài Màn hình chính iPhone giống hệt một ứng dụng cài thật theo **3 cách** sau:

### Cách 1: Tạo Icon Tự Động Hóa Nhanh Trong ∞Sideload (Khuyên Dùng — Nhanh Nhất)
1. Tại tab **Ứng dụng**, bấm vào nút **`⋯`** bên cạnh ứng dụng → chọn **Tạo icon** (`plus.square.on.square`).
2. **Nếu tạo lần đầu cho ứng dụng này:**
   - Một bảng hệ thống của iOS (**Thêm vào Siri / Phím tắt**) sẽ hiện ra với tên ứng dụng đã được điền sẵn → bạn chỉ cần bấm nút **Thêm vào Siri (Add to Siri)** (hoặc **Xong / Done**) ở dưới cùng.
3. Ngay lập tức, **∞Sideload** sẽ tự động thực hiện 2 việc cùng lúc:
   - Tự động trích xuất **Logo gốc độ phân giải cao (PNG)** của ứng dụng và lưu sẵn vào thư viện **Ảnh (Photos)** trên iPhone của bạn (hãy bấm *Cho phép thêm ảnh* nếu iOS hỏi quyền lần đầu).
   - Tự động nhảy thẳng sang màn hình chỉnh sửa của phím tắt đó trong ứng dụng **Phím tắt (Shortcuts)** của Apple.
4. Trong màn hình ứng dụng **Phím tắt** vừa mở ra:
   - Bấm vào biểu tượng **`ⓘ`** ở thanh dưới cùng (hoặc biểu tượng mũi tên **Chia sẻ** ở trên) → chọn **Thêm vào Màn hình chính (Add to Home Screen)**.
   - Chạm vào **ô biểu tượng xem trước** bên cạnh tên ứng dụng → chọn **Chọn ảnh (Choose Photo)** → chọn tấm ảnh logo của ứng dụng nằm ngay đầu tiên trong thư viện Ảnh của bạn.
   - Bấm **Thêm (Add)** ở góc trên bên phải → Icon ứng dụng đã xuất hiện ngoài Màn hình chính!

---

### Cách 2: Tạo Phím Tắt Thủ Công Chuẩn LiveContainer GitHub (Dùng Action AppIntent hoặc Launch URL)
Nếu bạn muốn tự thiết lập phím tắt mở ứng dụng theo đúng phong cách của **LiveContainer** (không hiện banner thông báo khi chuyển cảnh, kiểm soát sâu hành vi mở):

#### Bước 1: Lưu Logo & Sao chép Launch URL từ ∞Sideload
1. Trong tab **Ứng dụng** của ∞Sideload, bấm **`⋯` → Tạo icon**.
2. Mở mục **Cách khác (Alternatives)** ở bên dưới:
   - Bấm **Lưu logo vào Tệp** (hoặc dùng ảnh logo đã được tự lưu trong thư viện **Ảnh**).
   - Bấm **Sao chép tên `<Tên Ứng Dụng>`**.
   - Bấm **Sao chép liên kết mở `<Tên Ứng Dụng>`** (định dạng chuẩn: `sicontainer://launch?guest=<UUID>`).

#### Bước 2: Tạo Shortcut trong ứng dụng Phím tắt (Shortcuts) của iOS
1. Mở ứng dụng **Phím tắt (Shortcuts)** của Apple → bấm dấu **`+`** ở góc trên bên phải để tạo phím tắt mới.
2. Bạn có thể chọn **1 trong 2 kiểu tác vụ (Action)** sau:
   - **Kiểu 2A — Dùng AppIntent gốc của ∞Sideload (Khuyên dùng):**
     - Bấm **Thêm tác vụ (Add Action)** → gõ tìm **`∞Sideload`** → chọn tác vụ **"Mở ứng dụng trong ∞Sideload"** (`Open App in ∞Sideload`).
     - Chạm vào ô chữ màu xanh **`Ứng dụng`** và chọn đúng tên ứng dụng bạn muốn mở từ danh sách.
   - **Kiểu 2B — Dùng Launch URL kiểu LiveContainer:**
     - Bấm **Thêm tác vụ (Add Action)** → tìm và chọn tác vụ **"Mở URL" (`Open URLs`)** của hệ thống.
     - Chạm vào ô trống **`URL`** và **Dán (Paste)** liên kết `sicontainer://launch?guest=<UUID>` vừa sao chép ở Bước 1.
     - *(Hoặc chọn tác vụ **"Lấy liên kết mở ứng dụng"** của ∞Sideload nối vào tác vụ **"Mở URL"**).*
3. Bấm nút **Chạy thử (▶)** ở góc dưới bên phải để kiểm tra xem ứng dụng đã tự bật lên mượt mà chưa.

#### Bước 3: Đưa ra Màn hình chính với Icon gốc
1. Bấm biểu tượng **`ⓘ`** (hoặc nút **Chia sẻ**) → chọn **Thêm vào Màn hình chính (Add to Home Screen)**.
2. Đổi tên phím tắt trùng khớp với tên ứng dụng.
3. Chạm vào biểu tượng bên trái tên → chọn **Chọn ảnh (Choose Photo)** (hoặc **Chọn tệp / Choose File** nếu bạn lưu logo vào Tệp) → chọn logo của ứng dụng.
4. Bấm **Thêm (Add)** ở góc trên bên phải.

---

### Cách 3: Thêm Icon Qua Safari WebClip (Không Cần Qua Ứng Dụng Phím Tắt)
1. Trong màn hình **Tạo icon** của ứng dụng → mở mục **Cách khác** → bấm **Thêm bằng Safari**.
2. Safari sẽ mở trang cấu hình biểu tượng của riêng ứng dụng đó (đã nhúng sẵn tên, mã định danh `guest` và ảnh icon).
3. Trong Safari, bấm nút **Chia sẻ (Share)** (hình vuông có mũi tên chỉ lên ở thanh dưới cùng) → cuộn xuống chọn **Thêm vào MH chính (Add to Home Screen)** → bấm **Thêm (Add)**.

---

## 🔊 Phần 5: Giữ Phát Nền & Chống Bị Tắt Ngang (Background Audio Protection & Pinning)

Khi sử dụng các ứng dụng nghe nhạc, xem video phát nền (như YouTube, YouTube Music, Spotify, SoundCloud...) bên trong Container, **∞Sideload** trang bị **2 lớp bảo vệ RAM thông minh** để ứng dụng phát tiếng không bao giờ bị tắt khi bạn mở thêm ứng dụng khác:

### 1. Chế độ Tự Động Giữ Khi Đang Phát Tiếng (Auto Audio Protection)
- Với mọi ứng dụng có khai báo quyền âm thanh nền (`UIBackgroundModes: audio`), bạn sẽ thấy dòng chú thích dưới tên app:  
  *`🔊 Hỗ trợ phát nền (tự giữ khi phát tiếng hoặc bấm Loa để ghim)`*.
- Ngay khi ứng dụng đó bắt đầu phát nhạc hoặc âm thanh trong nền, **∞Sideload** tự động phát hiện trạng thái `audio_active` theo thời gian thực và chuyển nhãn sang màu xanh lá:  
  *`〰️ Đang phát tiếng nền (Tự động giữ)`*.
- Khi đang ở trạng thái này, nếu bạn bấm mở một ứng dụng thứ 2 từ Màn hình chính hoặc từ trong ∞Sideload, bộ điều phối Slot sẽ **tự động giữ nguyên Container đang phát nhạc** và chuyển ứng dụng thứ 2 sang Container phụ còn lại (`∞Sideload 1` hoặc `∞Sideload 2`).

### 2. Chế độ Ghim Cứng Ưu Tiên Phát Nền (Manual Pinning — Nút Cái Loa `🔊`)
Nếu bạn muốn **khóa cố định** một ứng dụng quan trọng trong RAM ngay cả khi bạn đang tạm dừng nhạc (Pause):
- Trên dòng của ứng dụng đó trong tab **Ứng dụng**, hãy bấm trực tiếp vào **nút biểu tượng cái Loa (`🔊`)** nằm ngay bên trái nút **Mở** *(hoặc bấm vào menu **`⋯` → Ghim giữ phát nền (Không bị tắt)**)*.
- Nút cái Loa sẽ sáng lên với nền màu xanh đậm, đồng thời hiện dòng chữ:  
  *`🔊 Đã ghim ưu tiên phát nền (Không bị tắt)`*.
- Để bỏ ghim, bạn chỉ cần chạm lại vào nút cái Loa đó một lần nữa.

---

## 🧩 Phần 6: Cài Đặt & Đồng Bộ Widget Ra Màn Hình Chính (WidgetKit)

**∞Sideload** tích hợp sẵn Extension **SIContainerWidget** giúp hiển thị nội dung Widget của ứng dụng khách ngay trên Màn hình chính hoặc Màn hình khóa của iPhone:

1. **Nhận diện ứng dụng hỗ trợ Widget:**
   - Khi bạn nhập và chuẩn bị một ứng dụng có chứa tiện ích mở rộng Widget, dưới tên ứng dụng sẽ tự động xuất hiện nhãn:  
     *`⊞ Hỗ trợ Widget (chọn ⋯ để đặt làm Widget)`*.
   - *(Ngay khi bạn bấm **Chuẩn bị** một ứng dụng có hỗ trợ Widget, ∞Sideload cũng tự động kích hoạt ứng dụng đó làm Widget mặc định).*
2. **Ghim cố định ứng dụng hiển thị trên Widget (Quyền ưu tiên cao nhất):**
   - Bấm vào nút **`⋯`** của ứng dụng bạn muốn hiển thị → chọn **Ghim cố định làm Widget & đồng bộ ngay** (ứng dụng được ghim sẽ hiện nhãn *`📌 Đã ghim cố định trên Widget ∞Sideload`*).
   - Lựa chọn ghim của bạn có quyền ưu tiên cao nhất: việc mở, sử dụng hay chuẩn bị bất kỳ ứng dụng nào khác trong Container sẽ **không bao giờ tự động thay thế** Widget bạn đã chọn.
   - Bạn cũng có thể bấm **`⋯` → Đồng bộ lại Widget ngay** bất cứ lúc nào để làm mới dữ liệu tức thì.
3. **Đưa Widget ra Màn hình chính iPhone:**
   - Ra ngoài Màn hình chính của iPhone → nhấn giữ vào vùng trống cho đến khi các biểu tượng rung nhẹ.
   - Bấm nút dấu **`+`** ở góc trên bên trái màn hình.
   - Cuộn tìm và chọn **∞Sideload** trong danh sách tiện ích.
   - Chọn kích thước Widget mong muốn (**Nhỏ / Vừa / Lớn**) → bấm **Thêm tiện ích (Add Widget)**.

---

## 🔄 Phần 7: Các Tính Năng Quan Trọng Khác Của ∞Sideload

### 1. Bộ Phản Xạ WireGuard Cục Bộ (`127.0.0.1:51820`) & Ưu Tiên `LocalDevVPN › WireGuard`
- **∞Sideload** tích hợp sẵn máy chủ phản xạ WireGuard (`em_proxy` / `Loopback.conf` / `SideStore.conf`) chạy ngay tại `127.0.0.1:51820` bên trong app (**0 cần VPS, 0 cần mở cổng, phản hồi `<1 ms`**).
- Với máy dùng **WireGuard** (`AllowedIPs = 10.7.0.1/32`), kết nối chỉ định tuyến duy nhất IP nội bộ `10.7.0.1` nên không làm chậm mạng Internet thường; tuỳ chọn *"Chỉ bật VPN khi cài/ký lại, xong tự tắt"* tự động bỏ qua WireGuard để tránh làm gián đoạn và chỉ tự bật/tắt nếu máy đang dùng **LocalDevVPN** cũ.

### 2. Tự Động Gia Hạn Chữ Ký 7 Ngày (Auto-Refresh & Shortcuts Automation)
- **Tự gia hạn khi mở app:** Khi bất kỳ ứng dụng nào còn dưới **2 ngày** hạn ký, ngay khi bạn mở **∞Sideload**, app sẽ tự động bật VPN và ký mới lại toàn bộ (`∞Sideload 1` → `∞Sideload 2` → `∞Sideload` Chính).
- **Thiết lập Tự động hóa 100% qua ứng dụng Phím tắt (Khuyên dùng):**
  1. Mở ứng dụng **Phím tắt (Shortcuts)** của iPhone → chọn tab **Tự động hóa (Automation)** ở dưới cùng → bấm **`+`**.
  2. Chọn **Thời gian trong ngày (Time of Day)** → chọn giờ cố định mỗi ngày (ví dụ `09:00`), chọn **Hằng ngày (Daily)** và tích chọn **Chạy ngay (Run Immediately)** → bấm **Tiếp**.
  3. Tìm tác vụ của **∞Sideload** và chọn **Ký lại tất cả app (Refresh All Apps)** (hoặc mở URL `sicontainer://refresh`).

### 3. Tự Cập Nhật Phiên Bản Mới Ngay Trong Ứng Dụng (In-App Self-Update)
- Khi có bản cập nhật mới trên GitHub Releases (`hongson117/InfinitySideload-releases`), bạn không cần tải lại bằng máy tính:
  1. Vào tab **Cài đặt** → mục **Cập nhật ∞Sideload**.
  2. Bấm **Kiểm tra phiên bản mới ngay** (hoặc bật *Kiểm tra phiên bản mới khi mở app*).
  3. Bấm **Tải, ký và cập nhật `0.1.0 · build ...`**:
     - Ứng dụng sẽ tự động tải `Sideload.ipa` chính thức từ GitHub, kiểm tra mã băm bảo mật **SHA-256**, giữ nguyên toàn bộ dữ liệu + App ID của máy bạn, cập nhật các Container phụ (`∞Sideload 1`, `∞Sideload 2`) và tự cài đè bản mới lên chính nó.

### 4. Hỗ Trợ Chứng Chỉ Đã Mua (`.p12` + `.mobileprovision` — Cài OTA Không Cần VPN)
- Nếu bạn có chứng chỉ nhà phát triển trả phí (`.p12` và `.mobileprovision`), vào tab **Tài khoản / Chứng chỉ** để nhập vào.
- Khi ký bằng chứng chỉ `.p12`, **∞Sideload** cài đặt trực tiếp theo giao thức OTA cục bộ (`127.0.0.1`) giống KSign/Feather mà **không cần dùng LocalDevVPN hay file ghép đôi**.

### 5. Chuyển Đổi Ngôn Ngữ Tức Thì (`VI` / `EN`)
- Bạn có thể bấm trực tiếp vào nút **`VI` / `EN`** ở góc trên bên trái của tab **Ứng dụng**, hoặc vào **Cài đặt → Ngôn ngữ / Language** để chuyển đổi tức thì giữa **Tiếng Việt**, **English**, hoặc **Tự động theo hệ thống** mà không cần khởi động lại ứng dụng.

### 6. Chẩn Đoán Kỹ Thuật & Sao Chép Crash Log 1 Chạm
- Nếu một file IPA bên thứ 3 gặp lỗi hoặc văng (crash) khi mở:
  - Bấm vào nút **`⋯`** của ứng dụng đó → chọn **Chẩn đoán & Sao chép thông tin IPA** (hoặc bấm **Sao chép toàn bộ Crash Log** ở đầu tab Ứng dụng).
  - Toàn bộ cấu trúc Mach-O, `LC_RPATH`, `Frameworks/`, `Info.plist` và Backtrace/Signal của lần crash gần nhất sẽ được chép sẵn vào bộ nhớ tạm (Clipboard) để bạn dán gửi trực tiếp cho AI kiểm tra.

### 7. Kiến Trúc Chống Phình Dung Lượng & Dọn Dẹp Bộ Nhớ Đệm (`Clear Cache`)
- **Dùng chung 1 bản `Prepared.app` duy nhất cho cả 3 Container:** Thay vì nhân bản theo từng slot, `∞Sideload` dùng chung duy nhất một gói `Prepared.app` cho cả `∞Sideload Chính`, `∞Sideload 1` và `∞Sideload 2`, giúp **tiết kiệm 75–80% dung lượng lưu trữ** cho mỗi ứng dụng được chuẩn bị.
- **Tự động thu hồi tệp IPA tạm:** Ngay sau khi nhập file `.ipa` từ Tệp/Share Sheet hoặc sau khi cài đặt/gia hạn xong `SideloadRunner1.ipa`, `SideloadRunner2.ipa`, `iContainer-self.ipa`, hệ thống tự động xóa bản sao IPA tạm thời để không chiếm dụng bộ nhớ.
- **Nút Dọn dẹp bộ nhớ đệm (`Clear Cache`):**
  - **Dọn theo từng ứng dụng:** Bấm nút **`⋯`** bên cạnh ứng dụng → chọn **Xóa bộ nhớ đệm (Clear Cache)** để xóa sạch `Library/Caches` và `tmp` (cache video, hình ảnh, dữ liệu tạm) của riêng ứng dụng đó.
  - **Dọn toàn bộ hệ thống:** Vào tab **Cài đặt → Dung lượng & Bộ nhớ đệm** → xem dung lượng có thể giải phóng theo thời gian thực và bấm **Dọn dẹp bộ nhớ đệm (Clear Cache)**. Toàn bộ ứng dụng đã cài, tài khoản đăng nhập, chứng chỉ, file ghép đôi và dữ liệu người dùng (`Documents`, `NSUserDefaults`) được **giữ nguyên 100%**.

---

## 🏅 Tác Giả & Ghi Công (Credits)

- **Credit by HongSon** (`@hongson117`) — Thiết kế kiến trúc Đa Container (`∞Sideload` + `Phụ 1` + `Phụ 2`), đồng bộ App Group thời gian thực, tự động cập nhật & tự gia hạn chữ ký không cần máy tính.

