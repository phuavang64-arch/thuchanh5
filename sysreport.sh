

#!/bin/bash

# Tac gia: Vang A Phua
# MSSV: 2400796
# Mo ta: Thu thap thong tin he thong Linux

# Kiem tra tham so dau vao
if [ $# -ne 1 ]; then
    echo "Cach dung: ./sysreport.sh <output_file>"
    exit 1
fi

output_file="$1"

# Ham tao bao cao
tao_bao_cao() {
    echo "====================================" > "$output_file"
    echo "       BAO CAO THONG TIN HE THONG" >> "$output_file"
    echo "Tac gia: Vang A Phua" >> "$output_file"
    echo "MSSV: 2400796" >> "$output_file"
    echo "====================================" >> "$output_file"

    echo "" >> "$output_file"
    echo "1. THOI GIAN BAO CAO" >> "$output_file"
    date >> "$output_file"

    echo "" >> "$output_file"
    echo "2. TEN MAY" >> "$output_file"
    hostname >> "$output_file"

    echo "" >> "$output_file"
    echo "3. PHIEN BAN KERNEL" >> "$output_file"
    uname -r >> "$output_file"

    echo "" >> "$output_file"
    echo "4. THONG TIN RAM" >> "$output_file"
    free -h >> "$output_file"

    echo "" >> "$output_file"
    echo "5. DUNG LUONG O DIA" >> "$output_file"
    df -h / >> "$output_file"

    echo "" >> "$output_file"
    echo "6. TONG SO TIEN TRINH" >> "$output_file"
    ps -e --no-headers | wc -l >> "$output_file"

    echo "" >> "$output_file"
    echo "7. TOP 5 TIEN TRINH DUNG RAM" >> "$output_file"
    ps aux --sort=-%mem | head -n 6 >> "$output_file"

    echo "" >> "$output_file"
    echo "8. DANH SACH NGUOI DUNG" >> "$output_file"
    awk -F: '$3 >= 1000 && $3 < 65534 {
        print "Username:", $1, "- UID:", $3
    }' /etc/passwd >> "$output_file"

    echo "" >> "$output_file"
    echo "9. DUNG LUONG CAC THU MUC" >> "$output_file"

    # Vong lap kiem tra cac thu muc
    for thu_muc in /etc /var /tmp; do
        if [ -d "$thu_muc" ]; then
            echo "Thu muc: $thu_muc" >> "$output_file"
            du -sh "$thu_muc" 2>/dev/null >> "$output_file"
        fi
    done

    echo "" >> "$output_file"
    echo "10. THONG TIN MANG" >> "$output_file"

    echo "Dia chi IP va trang thai card mang:" >> "$output_file"
    ip -br addr >> "$output_file"

    echo "" >> "$output_file"
    echo "Cac cong dang lang nghe:" >> "$output_file"
    ss -tuln >> "$output_file"

    echo "" >> "$output_file"
    echo "11. KIEM TRA DUNG LUONG O DIA" >> "$output_file"

    # Lay phan tram su dung o dia
    phan_tram=$(df -P / | awk 'NR==2 {
        gsub("%","",$5)
        print $5
    }')

    # Kiem tra va canh bao
    if [ "$phan_tram" -gt 80 ]; then
        echo "CANH BAO: O DIA SAP DAY (${phan_tram}%)" | tee -a "$output_file"
    else
        echo "O DIA ON DINH (${phan_tram}%)" | tee -a "$output_file"
    fi

    echo "" >> "$output_file"
    echo "========== KET THUC BAO CAO ==========" >> "$output_file"
}

# Goi ham tao bao cao
tao_bao_cao

echo "Da tao bao cao tai: $output_file"
