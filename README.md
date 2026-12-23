# Luyện B2 VSTEP

Trang tĩnh, toàn bộ mã trong index.html, không cần build.

## Deploy Vercel
1. Đưa index.html lên một repo GitHub.
2. Vercel > Add New > Project > chọn repo > Framework Preset: Other > Deploy.

Hoặc trong thư mục này chạy: npx vercel --prod

Tiến độ lưu theo trình duyệt và tên miền: dùng Cài đặt > Xuất dữ liệu / Khôi phục để chuyển.

## Đồng bộ Supabase
Chạy supabase.sql trong SQL Editor của Supabase (một lần), deploy lại, rồi đăng ký trong Cài đặt.

## Cập nhật nội dung (Đọc nhanh, Nói, Viết luận)
- Đọc nhanh: bấm từ để tra nghĩa, bấm câu để dịch (dịch câu dùng MyMemory, cần mạng), nút Bật mẹo từng đoạn.
- Nói: 3 phần theo cấu trúc VSTEP, có dàn ý gợi ý, bài nói mẫu, câu hỏi mở rộng.
- Viết luận: Bài 1 thư (3 ý bắt buộc) và Bài 2 luận (dàn ý theo 4 dạng đề), có bài mẫu.
- Hộp "Bài mới từ AI" nhận JSON theo mẫu yêu cầu được sao chép.

## Bản cập nhật giao diện và học tập
- Nghe: giọng đọc có nhấn nhá, ngắt nghỉ, hội thoại dùng hai giọng nữ/nam; chọn giọng và bật/tắt nhấn nhá trong mục Nghe. Bài nghe chia 3 mức Dễ / Vừa / Khó.
- Mọi danh sách chọn bài (Nghe, Đọc nhanh, Nói, Viết luận, Chủ đề thi, 12 thì) đều hiện rõ bài đã học, số lần và điểm cao nhất. Lịch sử cũ được tự đối chiếu để đánh dấu.
- Giao diện mới: sáng/tối (nút 🌓), thanh điều hướng dạng ứng dụng, thẻ từ vựng, câu hỏi hiện đúng/sai bằng màu.

## Nội dung theo tài liệu VSTEP của thầy Vũ Luân
- Chủ đề thi > Nghe: cấu trúc 35 câu / 45 phút, quy trình thi trên máy tính từ 2025, danh sách tài liệu Google Docs.
- Nói: thêm đề Part 1 (Free time và Neighbourhood) có bài mẫu; Part 2 nói 2 phút sau 1 phút chuẩn bị.
- Viết luận: thêm đề Bài 1 dạng email trả lời Jane có thư mẫu; hướng dẫn nêu 4 tiêu chí chấm.
- Đọc nhanh: thêm bài về tìm việc sau tuổi 50, với các dạng câu hỏi nghĩa của từ, chi tiết, paraphrase, từ thay thế, tiêu đề.

## Trò chơi và âm thanh
- Tab Trò chơi: Ghép từ, Đoán nhanh, Xếp chữ, Dịch câu Việt sang Anh, Dịch câu Anh sang Việt; mỗi trò có 3 mức Dễ, Vừa, Khó, lưu điểm cao nhất.
- Âm thanh tạo bằng Web Audio, không cần file. Nút 🔊 ở góc trên bật hoặc tắt (nhớ lựa chọn).
- Âm thanh bổ sung: lật thẻ từ vựng, đếm ngược 5 giây cuối, đạt đủ số từ khi viết; điểm dưới 50% phát âm thua thay vì âm thắng.

## Bài học AI tự cập nhật mỗi ngày (tùy chọn)
Cần: khóa API của Anthropic (có tính phí theo lượng dùng) và dự án Supabase.
1. Trong Supabase > SQL Editor, chạy daily_packs.sql (một lần).
2. Trên Vercel > Settings > Environment Variables, thêm:
   - ANTHROPIC_API_KEY: khóa API của Anthropic
   - SUPABASE_SERVICE_ROLE_KEY: khóa service_role của Supabase (bí mật, chỉ đặt ở Vercel)
   - CRON_SECRET: một chuỗi ngẫu nhiên dài do bạn tự đặt
   - CLAUDE_MODEL (không bắt buộc): tên mô hình muốn dùng
3. Deploy lại. Vercel tự gọi /api/daily lúc 03:00 giờ Việt Nam mỗi ngày.
4. Chạy thử ngay: mở https://TEN-MIEN-CUA-BAN/api/daily?key=CRON_SECRET
5. Trong web: Cài đặt > Cập nhật ngay, hoặc cứ mở trang là web tự lấy gói mới.
Không có khóa API thì các mục "Bài mới hôm nay từ AI" vẫn dùng được bằng cách sao chép - dán qua claude.ai.

## Giao diện mới (thiết kế lại)
- Màn hình chủ có thẻ "Học ngay" với vòng tiến độ 7 việc trong ngày, nút bắt đầu việc kế tiếp và lưới chọn kỹ năng.
- Mỗi kỹ năng có một màu riêng (Từ vựng vàng, Nghe xanh da trời, Đọc xanh lá, Nói cam, Viết xanh ngọc, Ngữ pháp tím, Trò chơi hồng); nút và thanh tiến độ đổi theo màu khi vào từng mục.
- Máy tính: menu bên trái. Điện thoại: thanh menu nổi ở dưới. Có chế độ sáng và tối.
- Phông chữ: Baloo 2 cho tiêu đề, Be Vietnam Pro cho nội dung.
