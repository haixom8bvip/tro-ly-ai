# Trợ Lý AI

App trên Windows để trò chuyện / viết kịch bản, tạo ảnh, tìm và đọc web, và nhờ AI thao tác trên máy (hỏi duyệt từng lệnh).
Dùng key API của bạn (kiểu OpenAI, mặc định trạm kuaipao.pro). Key được mã hóa và chỉ nằm trên máy bạn.

## Cài đặt (1 lệnh)

1. Bấm phím **Windows**, gõ `PowerShell`, mở **Windows PowerShell**.
2. Dán lệnh dưới đây rồi bấm **Enter**:

```powershell
irm https://raw.githubusercontent.com/haixom8bvip/tro-ly-ai/main/cai_dat.ps1 | iex
```

Lệnh tải bản mới nhất (khoảng 115 MB), kiểm tra tệp, cài vào `%LOCALAPPDATA%\Programs\TroLyAI`, tạo shortcut **Trợ Lý AI** trên Desktop và Start Menu, rồi mở app.
Không cần quyền admin.

Lần đầu mở app: vào trang **Cài đặt**, dán key API của bạn.

## Tự cập nhật

Mỗi lần mở (và cứ 6 giờ một lần), app tự kiểm tra bản mới ở trang này. Có bản mới thì app hỏi, tải về, kiểm tra rồi khởi động lại.
Lịch sử trò chuyện, key và cài đặt giữ nguyên. Muốn kiểm tra ngay: bấm dòng số phiên bản ở góc dưới bên trái app.

## Cách khác: tải tay

Vào [Releases](https://github.com/haixom8bvip/tro-ly-ai/releases/latest), tải `TroLyAI.exe` và chạy.
Nếu Windows hiện "Windows protected your PC", bấm **More info → Run anyway** (app chưa ký số).
Cài theo lệnh ở trên thì không gặp cảnh báo này.

## Gỡ cài đặt

Xóa thư mục `%LOCALAPPDATA%\Programs\TroLyAI` và shortcut **Trợ Lý AI**.
Muốn xóa cả lịch sử và key: xóa thêm `%APPDATA%\TroLyAI`.
