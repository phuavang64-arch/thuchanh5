# SysReport - Phien ban mang tren feature

# Noi dung tu nhanh main va feature
# SysReport - Phien ban chinh tren main

## 1. Giới thiệu
SysReport là chương trình được viết bằng Bash Shell trên Linux. Chương trình có chức năng thu thập thông tin hệ thống và xuất thành báo cáo để người dùng theo dõi tình trạng hoạt động của máy tính.

## 2. Thông tin 
- Họ tên: Vàng A Phùa
- MSSV: 2400796

## 3. Chức năng chính
- Hiển thị thời gian tạo báo cáo.
- Hiển thị tên máy tính và phiên bản Kernel.
- Thống kê dung lượng RAM.
- Kiểm tra dung lượng ổ đĩa.
- Đếm số lượng tiến trình đang chạy.
- Hiển thị 5 tiến trình sử dụng RAM nhiều nhất.
- Liệt kê người dùng hệ thống có UID từ 1000 trở lên.
- Cảnh báo khi dung lượng ổ đĩa sử dụng vượt quá 80%.

## 4. Cài đặt
- Sử dụng hệ điều hành Ubuntu/Linux.
- Mở Terminal tại thư mục chứa dự án.
- Cấp quyền thực thi cho chương trình bằng lệnh:

        chmod +x sysreport.sh

## 5. Cách sử dụng
Chạy chương trình bằng lệnh:

        ./sysreport.sh report_2400796.txt

Sau khi chạy thành công, chương trình sẽ tạo file báo cáo có tên report_2400796.txt trong thư mục dự án.
