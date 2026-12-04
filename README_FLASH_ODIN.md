# Hướng dẫn Build & Flash TWRP cho Samsung SM-G887N (a8sqlte)

## 1. Chuẩn bị file Kernel/Recovery gốc (Bắt buộc)
1. Tải đúng bản Firmware Stock Android 10 (One UI 2) đang chạy trên máy **SM-G887N** của bạn.
2. Giải nén gói `AP_*.tar.md5` (dùng 7-Zip hoặc `tar -xvf`).
3. Tìm file `recovery.img.lz4` và giải nén thành `recovery.img`:
   ```bash
   lz4 -d recovery.img.lz4 recovery.img
   ```
4. Đặt file `recovery.img` vào thư mục `stock/recovery.img` trong repo GitHub (hoặc nhập link trực tiếp khi chạy GitHub Actions).

## 2. Đẩy nhanh lên GitHub bằng script tích hợp
Trong gói ZIP có sẵn file `push_to_github.sh`. Trên Termux hoặc Linux/Git Bash, chỉ cần chạy:
```bash
unzip -o "$(ls -t ~/storage/downloads/twrp-tree-*.zip | head -n 1)" -d ~/twrp-build && cd ~/twrp-build && bash push_to_github.sh
```

## 3. Chạy biên dịch trên GitHub Actions
1. Vào tab **Actions** trên repo GitHub -> chọn **Build TWRP for SM-G887N (a8sqlte)** -> bấm **Run workflow**.
2. Sau khoảng 25–40 phút, tải artifact `TWRP-SM-G887N-a8sqlte-twrp-11` chứa:
   - `recovery.img`
   - `twrp-sm-g887n-a8sqlte.tar` (đã đóng gói sẵn recovery.img + vbmeta.img tắt AVB)

## 4. Flash qua Odin trên Windows
1. Đưa máy vào **Download Mode**: tắt nguồn, giữ **Volume Up + Volume Down** đồng thời cắm cáp USB vào PC, bấm Volume Up để xác nhận.
2. Mở **Odin3** (v3.14.x):
   - Vào tab **Options**, **BỎ TICK** mục **Auto Reboot** (rất quan trọng để Android gốc không tự ghi đè lại Stock Recovery).
   - Chọn mục **AP**, nạp file `twrp-sm-g887n-a8sqlte.tar`.
3. Nhấn **Start** và đợi báo **PASS!**.

## 5. Vào TWRP lần đầu & Chống Bootloop
1. Khi cáp vẫn cắm, giữ đồng thời **Volume Down + Power** khoảng 7 giây để màn hình tắt hẳn.
2. Ngay khi màn hình vừa tắt, chuyển sang giữ **Volume Up + Power** cho đến khi vào giao diện TWRP.
3. Nếu không thấy bộ nhớ trong (do mã hóa FBE): vào **Wipe -> Format Data -> gõ yes** (lưu ý xóa sạch dữ liệu).
4. Flash ngay file `Magisk.zip` hoặc `Multidisabler-samsung.zip` trước khi chọn **Reboot System** để vô hiệu hóa `dm-verity` và `recovery-from-boot.p`.
