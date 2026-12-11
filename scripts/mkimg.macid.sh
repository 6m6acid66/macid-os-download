profile_macid() {
	title="MACID_OS"
	desc="MACID_OS Alpine live system"
	profile_base
	profile_abbrev="macid"
	image_ext="iso"
	output_format="iso"
	arch="x86_64"
	kernel_flavors="lts"
	kernel_addons=
	modloop_sign=no
	apks="$apks
		alpine-base alpine-conf openrc busybox-openrc eudev udev-init-scripts
		doas bash nano less htop mc ncdu fastfetch
		util-linux util-linux-misc lsblk usbutils pciutils e2fsprogs dosfstools
		ntfs-3g parted efibootmgr
		iproute2 iputils bind-tools openssh openssh-client nmap-ncat curl wget
		xorg-server xinit xf86-input-libinput xf86-video-vesa mesa-dri-gallium mesa-egl
		openbox feh xterm font-dejavu font-noto-emoji
		gtk+3.0 py3-gobject3 py3-cairo python3 adwaita-icon-theme
		dbus qemu-guest-agent spice-vdagent chafa
		linux-lts linux-firmware-none"
}
