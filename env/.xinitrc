## --- CẤU HÌNH BIẾN MÔI TRƯỜNG CHO FCITX5 ---
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
export SDL_IM_MODULE=fcitx
export GLFW_IM_MODULE=ibus

# --- Các cấu hình chạy ngầm làm nền ---
xinput set-prop "FTCS0038:00 2808:0106 Touchpad" "libinput Tapping Enabled" 1 &
#feh --bg-scale ~/Pictures/wallpaper.jpg &

# --- KHỞI ĐỘNG CÁC ỨNG DỤNG CHẠY NGẦM HỆ THỐNG ---
# 1. Bật bộ gõ tiếng Việt Fcitx5
fcitx5 -d &
clipmenud &
slstatus &
# 2. Bật quản lý Clipboard CopyQ
copyq &
dunst &
kanata-notify.sh &
# ~/dwm-flexipatch/dwm_status_update.sh &
# 3. Bật công cụ chụp màn hình Flameshot
# flameshot &

(sleep 1 && xmodmap -e "keycode 191 = F13 NoSymbol F13") &

# --- Chọn Window Manager để quẩy ở đây ---

exec dwm > /tmp/dwm.log 2>&1       # Nếu muốn vào dwm
# exec i3      # Nếu muốn vào i3 (bỏ dấu # ở đầu để kích hoạt)
#exec cinnamon-session # Nếu muốn vào Cinnamon
