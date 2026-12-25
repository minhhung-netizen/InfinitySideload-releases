# Fix-Lockdown cho Windows

Tiện ích tùy chọn của fork `minhhung-netizen`, không phải bản cập nhật ứng dụng hay bộ cài USB. Chỉ cân nhắc nếu đang lỗi ghép đôi và có tệp `.plist.tmp` còn sót. Đã thử với hồ sơ giả trên Windows PowerShell 5.1, chưa xác nhận với iPhone thật.

[Tải Fix-Lockdown-Windows.zip](https://raw.githubusercontent.com/minhhung-netizen/InfinitySideload-releases/main/fix-lockdown-windows/Fix-Lockdown-Windows.zip) · [Xem BAT](Fix-Lockdown-Windows.bat) · [Xem PowerShell](Fix-Lockdown.ps1)

## Cách dùng

1. Giải nén vào một thư mục riêng, giữ BAT và PS1 cạnh nhau. Không chép đè vào bộ cài. Nếu Windows chặn script, hãy dừng, không tắt chính sách bảo mật.
2. Rút cáp USB và đóng các chương trình Apple. Mở `Fix-Lockdown-Windows.bat` để xem trước. Tùy chọn `--check` trong cmd chỉ kiểm tra trình mở, không đọc hồ sơ.
3. Đối chiếu đuôi mã thiết bị. **Nhấn Enter để hủy.** Chỉ khi chắc chắn muốn thay tệp, chạy với quyền quản trị và nhập đúng `SUA`. Công cụ không tự nâng quyền.

Công cụ chỉ xử lý thư mục `C:\ProgramData\Apple\Lockdown` khi có duy nhất một cặp XML phù hợp. Bản tạm phải khác nội dung, không cũ hơn và khớp thông tin máy, chứng chỉ và khóa với bản hiện tại. Không hỗ trợ plist nhị phân, tệp thiếu cặp hay ghép đôi tạo khóa mới. Không thay quyền truy cập. Chỉ dùng khi thư mục được bảo vệ và không có chương trình khác đang ghi.

## Sao lưu và khôi phục

Khi thay tệp, bản cũ được giữ ngay cạnh tệp đích với tên `<tên>.plist.<mã riêng>.bak`. Giữ kín cả tệp gốc và bản sao. Nếu có lỗi sau bước thay, tệp có thể đã đổi: kiểm tra bản sao theo mã vừa hiển thị trước khi làm tiếp.

Để khôi phục, rút cáp và đóng phần mềm Apple. Giữ riêng bản hiện tại ở nơi hạn chế truy cập, rồi khôi phục đúng bản `.bak` về tên `.plist` ban đầu trong cùng thư mục. Không xóa hồ sơ của thiết bị khác.
