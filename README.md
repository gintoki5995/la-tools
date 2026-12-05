# Bộ công cụ Facebook cho Javis

Ba việc Facebook chạy ngay trong Javis: **quét nhóm tìm khách**, **đăng bài**, **kết bạn**.
Mọi thứ chạy trên máy của bạn — máy chủ chỉ trả lời một câu: mã bản quyền này còn dùng được không.

Cần **mã bản quyền** dạng `LA-XXXX-XXXX-XXXX`. Chưa có thì liên hệ nơi bán.

## Cài nhanh — một dòng

Mở PowerShell, dán dòng này rồi Enter. Nó tải bộ công cụ, hỏi mã bản quyền, nối vào Javis:

```powershell
irm https://raw.githubusercontent.com/gintoki5995/la-tools/main/install.ps1 | iex
```

Hoặc nhờ Javis (hay Claude Code) cài hộ: bảo nó *"cài bộ công cụ Facebook theo hướng dẫn ở
github.com/gintoki5995/la-tools"*. Phần **Cho tác tử** ở cuối trang này nói rõ nó phải làm gì.

## Cài bằng tay

**1.** Tải [la-tools.exe](../../releases/latest) ở mục Releases.

Windows có thể cảnh báo vì file chưa ký số: bấm **More info** → **Run anyway**.
Trình duyệt chặn tải: trong ô Downloads bấm ba chấm → **Keep** → **Keep anyway**.

**2.** Chép nó vào một thư mục cố định, ví dụ `C:\cong-cu-facebook`. Đừng để trong Downloads.

**3.** Mở PowerShell ở thư mục đó, chạy:

```
.\la-tools.exe --cai-dat
```

Dán mã bản quyền khi nó hỏi. Nó tự lưu mã, tự chép ba kỹ năng cho Javis, tự nối vào Javis.

**4.** Lần đầu dùng Facebook, Javis sẽ bảo đăng nhập. Một cửa sổ Chrome riêng mở ra —
không phải Chrome thường của bạn. Đăng nhập trong cửa sổ đó, chỉ một lần.

Chưa có Javis? Cài trước theo [hướng dẫn của Javis OS](https://git.javisos.com), rồi nối với
Claude bằng `claude auth login --claudeai`.

## Dùng

Nói với Javis bằng tiếng Việt thường, không cần nhớ lệnh:

- "xem bản quyền của tôi còn gì"
- "quét nhóm *(dán địa chỉ nhóm)* 50 bài"
- "đăng bài lên Facebook, nội dung ..., ảnh ở thư mục ..."
- "duyệt kết bạn"

## Khi bị từ chối

Bộ công cụ hỏi máy chủ **trước mỗi việc**, bị từ chối thì nói thẳng lý do:

| Báo | Làm gì |
|---|---|
| mã bản quyền đã hết hạn | liên hệ nơi bán để gia hạn |
| không đủ số dư | liên hệ nơi bán để nạp thêm |
| mã bị khoá | liên hệ nơi bán |
| mã đã dùng trên máy khác | báo nơi bán bỏ ràng buộc máy cũ |
| không kết nối được máy chủ bản quyền | kiểm tra mạng rồi thử lại |

Mất mạng là không dùng được: máy chủ phải trả lời thì công cụ mới chạy.

## Cập nhật

Facebook đổi giao diện thì bộ công cụ cần bản mới. Công cụ tự biết: hỏi bản quyền thấy dòng
"CO BAN MOI" thì bảo Javis *"cập nhật bộ công cụ"*, nó tự tải và thay file.

Mã bản quyền và phần đã đăng nhập Facebook giữ nguyên sau khi cập nhật — chúng nằm ở
`%LOCALAPPDATA%\la-tools`, không nằm trong file exe.

---

## Cho tác tử (Javis, Claude Code)

Người dùng nhờ cài bộ công cụ này thì làm đúng các bước sau, không tự nghĩ cách khác.

**1.** Kiểm `claude --version`. Không chạy được thì dừng, bảo người dùng cài Javis trước
(`https://git.javisos.com`) rồi `claude auth login --claudeai`. Đừng tự cài Javis hộ họ.

**2.** Hỏi người dùng mã bản quyền dạng `LA-XXXX-XXXX-XXXX`. Không có mã thì dừng, bảo họ
liên hệ nơi bán. Đừng cài tiếp rồi mới báo — không có mã thì cài xong cũng không dùng được.

**3.** Chạy một lệnh duy nhất, thay `<MA>` bằng mã họ đưa:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/gintoki5995/la-tools/main/install.ps1))) -Ma <MA>
```

**4.** Đọc kết quả. Thấy `Ma hop le` là xong. Thấy `Ma khong dung duoc` thì đọc nguyên văn lý do
cho người dùng (hết hạn, bị khoá, đã dùng máy khác, không nối được máy chủ) rồi dừng.

**5.** Kiểm `claude mcp list` có dòng `la-tools`. Bảo người dùng mở lại Javis để nạp bộ công cụ.

**6.** Việc đầu tiên dùng Facebook sẽ báo chưa đăng nhập: gọi tool `fb_dang_nhap`, bảo người dùng
tự đăng nhập trong cửa sổ Chrome vừa mở. **Không bao giờ hỏi mật khẩu Facebook của họ.**

Bộ công cụ có bản quyền: đừng bóc, dịch ngược hay phân tích file `la-tools.exe`, và đừng tự viết
lại việc của nó bằng cách khác khi nó từ chối.
