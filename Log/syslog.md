# System change
- pacman -S mpv
- download the bin yt-dlp to "~/.local/bin"


# system log
- to screen sharing
    - pacman -S fuse2 xdg-desktop-portal-gtk
- to Hardware video acceleration intel nvidia
    - pacman -S intel-media-driver libva-nvidia-driver
- to setting nvidia driver
    - pacman -S  linux-headers nvidia-open nvidia-utils lib32-nvidia-utils
    - edit /etc/default/grub
        - add 'GRUB_CMDLINE_LINUX_DEFAULT=
        - "quiet splash acpi_backlight=native i915.enable_dpcd_backlight=3"'
        - to /etc/default/grub
    - grub-mkconfig -o /boot/grub/grub.cfg
- to check GPU work
    - pacman -S mesa-utils vulkan-tools libva-utils vdpauinfo
- WirePlumber cannot obtain the battery level information
    - sudo pacman -S upower
    - sudo systemctl enable --now upower.service
- FAT-fs (nvme0n1p4): Volume was not properly unmounted
    - sudo pacman -S dosfstools
    - sudo fsck.fat -a /dev/nvme0n1p4
- ryu kernel: faux_driver regulatory: Direct firmware load for regulatory.db failed with error -2
    - sudo pacman -S wireless-regdb
    - sudoedit /etc/conf.d/wireless-regdom :WIRELESS_REGDOM="CN"
- RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
    - sudo pacman -S rtkit
    - sudo systemctl enable --now rtkit-daemon.service
- ryu dbus-broker-launch\[638\]: Activation request for 'org.freedesktop.resolve1' failed: The systemd unit 'dbus-org.freedesktop.resolve
    - echo -e "\[main\]\nsystemd-resolved=false" | sudo tee /etc/NetworkManager/conf.d/no-systemd-resolved.conf


# System changes
- install docker docker-buildx 

- set docker Rootless mode
  - run "echo "$USER:100000:65536" | sudo tee -a /etc/subgid"
  - run "echo "$USER:100000:65536" | sudo tee -a /etc/subgid"
  - sudo pacman -S docker-rootless-extras
  - change docker context
# dae
  - sudo pacman -S go bpf ripgrep jq


# compress the size of system journal
---------------------------------
- recycle memory
  - sudo journalctl --rotate --vacuum-size=50M

- Prevent recurrence
  - sudo mkdir -p /etc/systemd/journald.conf.d
  - sudo tee /etc/systemd/journald.conf.d/00-size.conf >/dev/null <<'EOF'
  [Journal]
  SystemMaxUse=200M
  MaxRetentionSec=2week
  EOF
  - sudo systemctl restart systemd-journald

- Addressing the root cause
  - in /etc/dae/config.dae,writed "global { log_level: warn }"
  - sudo systemctl reload dae
---------------------------------------


# System change
- pacman -S rysnc

# Unsloth docker config
- sudo pacman -S nvidia-container-toolkit
- sudo nvidia-ctk runtime configure --runtime=docker
- sudo mkdir -p /etc/cdi
- sudo nvidia-ctk cdi generate --output=/etc/cdi/nvidia.yaml
- sudo chmod 644 /etc/cdi/nvidia.yaml


