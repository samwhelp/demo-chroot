

################################################################################
### Head: Master / Sys / Chroot
##

sys_chroot_run () {

	local chroot_dir_path="${REF_CHROOT_DIR_PATH}"

	echo
	echo env DEBIAN_FRONTEND=noninteractive chroot "${chroot_dir_path}" ${@}
	echo
	env DEBIAN_FRONTEND=noninteractive chroot "${chroot_dir_path}" ${@}

}

sys_chroot () {

	local chroot_dir_path="${REF_CHROOT_DIR_PATH}"

	echo
	echo env DEBIAN_FRONTEND=noninteractive chroot "${chroot_dir_path}"
	echo
	env DEBIAN_FRONTEND=noninteractive chroot "${chroot_dir_path}"

}

##
### Tail: Master / Sys / Chroot
################################################################################


################################################################################
### Head: Master / Sys / Chroot / Mount
##

sys_distro_mount_for_chroot () {

	local chroot_dir_path="${REF_CHROOT_DIR_PATH}"

	if ! [ -d "${chroot_dir_path}" ]; then

		echo
		echo "##"
		echo "## ## Dir Not Exists"
		echo "##"
		echo
		echo "[Dir for chroot Not Exists]: ${chroot_dir_path}"
		echo

		return 0
	fi


	##
	## https://github.com/mvallim/live-custom-ubuntu-from-scratch/blob/master/scripts/build.sh#L46-L52
	##

	##
	## mount --bind /dev "${chroot_dir_path}"/dev || true
	## mount --bind /run "${chroot_dir_path}"/run || true
	##
	## chroot "${chroot_dir_path}" mount none -t proc /proc || true
	## chroot "${chroot_dir_path}" mount none -t sysfs /sys || true
	## chroot "${chroot_dir_path}" mount none -t devpts /dev/pts || true
	##


	echo
	echo mount --bind /dev "${chroot_dir_path}"/dev
	echo
	mount --bind /dev "${chroot_dir_path}"/dev || true


	echo
	echo mount --bind /run "${chroot_dir_path}"/run
	echo
	mount --bind /run "${chroot_dir_path}"/run || true




	echo
	echo chroot "${chroot_dir_path}" mount none -t proc /proc
	echo
	chroot "${chroot_dir_path}" mount none -t proc /proc || true


	echo
	echo chroot "${chroot_dir_path}" mount none -t sysfs /sys
	echo
	chroot "${chroot_dir_path}" mount none -t sysfs /sys || true


	echo
	echo chroot "${chroot_dir_path}" mount none -t devpts /dev/pts
	echo
	chroot "${chroot_dir_path}" mount none -t devpts /dev/pts || true


	return 0
}

sys_distro_unmount_for_chroot () {

	local chroot_dir_path="${REF_CHROOT_DIR_PATH}"

	if ! [ -d "${chroot_dir_path}" ]; then

		echo
		echo "##"
		echo "## ## Dir Not Exists"
		echo "##"
		echo
		echo "[Dir for chroot Not Exists]: ${chroot_dir_path}"
		echo

		return 0
	fi


	##
	## https://github.com/mvallim/live-custom-ubuntu-from-scratch/blob/master/scripts/build.sh#L54-L60
	##

	##
	## chroot "${chroot_dir_path}" umount /proc || true
	## chroot "${chroot_dir_path}" umount /sys || true
	## chroot "${chroot_dir_path}" umount /dev/pts || true
	##
	## umount "${chroot_dir_path}"/dev || true
	## umount "${chroot_dir_path}"/run || true
	##


	echo
	echo chroot "${chroot_dir_path}" umount /proc
	echo
	chroot "${chroot_dir_path}" umount /proc || true


	echo
	echo chroot "${chroot_dir_path}" umount /sys
	echo
	chroot "${chroot_dir_path}" umount /sys || true


	echo
	echo chroot "${chroot_dir_path}" umount /dev/pts
	echo
	chroot "${chroot_dir_path}" umount /dev/pts || true




	echo
	echo umount "${chroot_dir_path}"/dev
	echo
	umount "${chroot_dir_path}"/dev || true


	echo
	echo umount "${chroot_dir_path}"/run
	echo
	umount "${chroot_dir_path}"/run || true


	return 0
}

##
### Tail: Master / Sys / Chroot / Mount
################################################################################
