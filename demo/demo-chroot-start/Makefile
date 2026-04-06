
default: help
.PHONY: default

help:
	@echo 'Usage:'
	@echo '	$$ make [action]'
	@echo
	@echo 'Ex:'
	@echo '	$$ make'
	@echo '	$$ make help'
	@echo
	@echo '	$$ make distro-mount'
	@echo '	$$ make chroot'
	@echo '	$$ make distro-unmount'
	@echo
.PHONY: help




distro-mount:
	./distro-mount.sh
.PHONY: distro-mount


distro-unmount:
	./distro-unmount.sh
.PHONY: distro-unmount




chroot:
	./chroot.sh
.PHONY: chroot
