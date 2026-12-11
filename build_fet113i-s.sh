#!/bin/bash

if [ -z $CROSS_COMPILE ]; then
	export CROSS_COMPILE=arm-linux-gnueabihf-
fi

if [ -f .config ]; then
	make $*
else
	make forlinx_ok113i_defconfig
	make $*
fi

if [ -f u-boot-sunxi-with-spl.bin ]; then
	echo Build ready
	echo Write to SD-Card with
	echo sudo dd if=u-boot-sunxi-with-spl.bin of=/dev/sdcard bs=1024 seek=8 conv=fsync
	echo Or burn eMMC with
	echo not in this time, sorry!
fi
