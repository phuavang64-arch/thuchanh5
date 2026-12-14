

## 1. Phân biệt git revert và git reset --hard

- git revert: Dùng để hoàn tác một commit bằng cách tạo ra một commit mới đảo ngược những thay đổi của commit trước đó. Lịch sử Git vẫn được giữ nguyên.
- git reset --hard: Dùng để đưa nhánh hiện tại về một commit cũ và loại bỏ các thay đổi trong những commit phía sau khỏi lịch sử nhánh. Những thay đổi chưa commit trong thư mục làm việc cũng có thể bị xóa.

Kết luận: git revert an toàn hơn khi làm việc nhóm vì không viết lại lịch sử đã chia sẻ; git reset --hard cần sử dụng cẩn thận vì có thể làm mất dữ liệu.

## 2. Phân biệt giấy phép MIT và GPL-3.0

- MIT: Là giấy phép mã nguồn mở có tính chất permissive (cho phép sử dụng rộng rãi). Người dùng có thể sử dụng, sửa đổi và phân phối phần mềm, kể cả trong phần mềm thương mại, với điều kiện giữ lại thông báo bản quyền và giấy phép.
- GPL-3.0: Là giấy phép mã nguồn mở có tính chất copyleft. Khi phân phối phiên bản đã sửa đổi hoặc tác phẩm phái sinh thuộc phạm vi giấy phép, phải cung cấp mã nguồn theo GPL-3.0 và giữ các quyền tự do tương ứng.

Khác biệt chính: MIT linh hoạt hơn khi sử dụng mã nguồn trong phần mềm có giấy phép khác, còn GPL-3.0 yêu cầu duy trì các điều kiện copyleft khi phân phối phần mềm thuộc phạm vi giấy phép.

## 3. Ba phần mềm mã nguồn mở và giấy phép

- Ubuntu: GNU GPL và nhiều giấy phép mã nguồn mở khác nhau.
- Git: GNU GPL phiên bản 2 (GPL-2.0).
- GNU Bash: GNU GPL phiên bản 3 (GPL-3.0).

CPU temperature reporting is proposed as a future enhancement.
