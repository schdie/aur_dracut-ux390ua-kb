#!/bin/bash
check() { return 0; }
depends() { echo "systemd"; }

installkernel() {
    # kernel modules
    hostonly='' instmods asus_nb_wmi
}

install() {
    # copy the runtime shell script into the initramfs
    inst /usr/lib/dracut/modules.d/90asus-backlight/asus-backlight.sh /usr/bin/asus-backlight.sh
    
    # the actual service file
    mkdir -p "${initdir}/${systemdsystemunitdir}"
    cat <<EOF > "${initdir}/${systemdsystemunitdir}/asus-backlight.service"
[Unit]
Description=Turn on the ASUS ux390 keyboard backlight before LUKS
DefaultDependencies=no
After=systemd-modules-load.service systemd-udev-trigger.service
Before=systemd-cryptsetup@.service systemd-ask-password-console.service

[Service]
Type=oneshot
ExecStart=/usr/bin/asus-backlight.sh
RemainAfterExit=yes

[Install]
WantedBy=cryptsetup.target
EOF

    # enable the service
    mkdir -p "${initdir}/${systemdsystemunitdir}/cryptsetup.target.wants"
    ln_r "../asus-backlight.service" "${systemdsystemunitdir}/cryptsetup.target.wants/asus-backlight.service"
}
