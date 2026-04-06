#!/usr/bin/env bash


################################################################################
### Head: Note
##

##
## ## Link
##
## * https://github.com/samwhelp/skel-project-plan/blob/master/develop/sh/project-helper/basic/helper/bin/distro_mount.sh
##

##
### Tail: Note
################################################################################


################################################################################
### Head: Bash
##

set -e						## exit on error
set -o pipefail				## exit on pipeline error
set -u						## treat unset variable as error

##
### Tail: Bash
################################################################################


################################################################################
### Head: Init
##

REF_CMD_FILE_NAME="$(basename "${0}")"
REF_BASE_DIR_PATH="$(dirname "$(realpath "${0}")")"
REF_INIT_DIR_PATH="${REF_BASE_DIR_PATH}/helper/ext"
. "${REF_INIT_DIR_PATH}/init.sh"

##
### Tail: Init
################################################################################


################################################################################
### Head: Portal / portal_chroot_run
##

portal_chroot_run () {

	#echo "portal_chroot_run"

	sudo "${REF_BASE_DIR_PATH}/raw-chroot-run.sh" ${@}

}

##
### Tail: Portal / portal_chroot_run
################################################################################


################################################################################
### Head: Main
##

__main__ () {

	portal_chroot_run "${@}"

}

__main__ "${@}"

##
### Tail: Main
################################################################################
