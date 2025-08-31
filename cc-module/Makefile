ifneq ($(KERNELRELEASE),)

obj-m := tcp_sage.o

else

KDIR := /lib/modules/$(shell uname -r)/build

# fixed key locations (no trailing spaces)
MOK_KEY      := /its/home/mm2350/bbr/MOK.key
MOK_CERT_DER := /its/home/mm2350/bbr/MOK.der
SIGN_TOOL := $(KDIR)/scripts/sign-file

default:
	$(MAKE) -C $(KDIR) M=$$PWD

sign: 
	"$(SIGN_TOOL)" sha256 "$(MOK_KEY)" "$(MOK_CERT_DER)" tcp_sage.ko

install: default
	sudo insmod tcp_sage.ko

uninstall:
	sudo rmmod tcp_sage.ko

reinstall: sign
	- sudo rmmod tcp_sage.ko
	sudo insmod tcp_sage.ko

clean:
	$(MAKE) -C /lib/modules/$(shell uname -r)/build M=$$PWD clean
endif
