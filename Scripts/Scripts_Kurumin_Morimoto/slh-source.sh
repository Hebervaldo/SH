#!/bin/bash
# requires:	- bash >= 2.05b
#		- wget
#		- patch
# licensed under the GPL2
###############################################################################

# user settings
WGET_OPTIONS="-qNc"
#WGET_OPTIONS="-Nc"
PATCH_VERBOSITY="--silent"
KERNELMIRROR="http://www.kernel.org/pub/linux/kernel"
NAME="`getent passwd $(id -u) | cut -d\: -f1`"
#DEF_CPU="-smp"
VER="$(wget -qO- http://www.kernel.org/kdist/finger_banner | grep "^The latest stable version of the Linux kernel is:" | cut -d\: -f2 | sed s/[[:blank:]]//g)"		# let's be boring and stable
#VER="$(wget -qO- http://www.kernel.org/kdist/finger_banner | grep "^The latest snapshot for the stable Linux kernel tree is:" | cut -d\: -f2 | sed s/[[:blank:]]//g)"	# -git nostrum quotidianum da nobis hodie
#VER="2.6.18.1-rc1"
REVISION="2"

STATIC_VERSION="2.6.18.1-slh-up-2"	#%STATIC_VERSION%

case ${VER} in
	2.6.18*)
		PATCH[1]="http://gaugusch.at/acpi-dsdt-initrd-patches/acpi-dsdt-initrd-v0.8.2-2.6.18.patch"
		PATCH[2]="http://kanotix.com/files/patches/t-sinus_111card-2.6.16.diff"
		PATCH[3]="$KERNELMIRROR/people/akpm/patches/2.6/2.6.18-rc7/2.6.18-rc7-mm1/broken-out/2.6-sony_acpi4.patch"
		PATCH[4]="http://kanotix.com/files/patches/ip1000a-2.6.18-rc5-git6-20060831-49.diff.bz2"
		PATCH[5]="http://kanotix.com/files/patches/2.6.17-rc2-usb_serial.diff"
		PATCH[6]="http://www.fr.zoreil.com/people/francois/misc/20060920-2.6.18-r8169-test.patch"
		PATCH[7]="http://kanotix.com/files/patches/2.6.18-via-quirks.patch"
		PATCH[8]="$KERNELMIRROR/people/akpm/patches/2.6/2.6.18/2.6.18-mm3/broken-out/non-libata-driver-for-jmicron-devices.patch"
		PATCH[9]="$KERNELMIRROR/people/akpm/patches/2.6/2.6.18/2.6.18-mm3/broken-out/jmicron-warning-fix.patch"
		PATCH[10]="http://kanotix.com/files/patches/2.6.18.1_bcm43xx-fix_watchdog_timeouts.diff"
		;;
	2.6.19*)
		PATCH[1]="http://gaugusch.at/acpi-dsdt-initrd-patches/acpi-dsdt-initrd-v0.8.2-2.6.18.patch"
		PATCH[2]="http://kanotix.com/files/patches/t-sinus_111card-2.6.16.diff"
		PATCH[3]="$KERNELMIRROR/people/akpm/patches/2.6/2.6.18-rc7/2.6.18-rc7-mm1/broken-out/2.6-sony_acpi4.patch"
		PATCH[4]="http://kanotix.com/files/patches/ip1000a-2.6.18-rc5-git6-20060831-49.diff.bz2"
		;;
	*)
		# generic kernel, not supported
		wget $WGET_OPTIONS "$KERNELMIRROR/v$KV/linux-$VER.tar.bz2"
		rm -rf "linux-$VER"
		tar -xjf "linux-$VER.tar.bz2" 2> /dev/null
		echo "unsupported kernel, abort abnormally!"
		exit 1
		;;
esac

###############################################################################

# determine DEF_CPU
CPU=$(dpkg-architecture -qDEB_BUILD_GNU_CPU)
case ${CPU} in
	i386|i486)
		ARCH=""
		[[ -z $DEF_CPU ]] && DEF_CPU="-up"
		;;
	x86_64)
		ARCH="64"
		[[ -z $DEF_CPU ]] && DEF_CPU="-smp"
		;;
	*)
		ARCH=${CPU}
		[[ -z $DEF_CPU ]] && DEF_CPU="-smp"
		;;
esac

# parse necessary info
VER="${VER}-${NAME}${ARCH}${DEF_CPU}-${REVISION}"
[ -n "$STATIC_VERSION" ] && VER="$STATIC_VERSION"
VAR=(${VER/-/ })
EV="-${VAR[1]}"
VAR=(${VAR[0]//./ })
STABLE="${VAR[3]}"
KV=${VAR[0]}.${VAR[1]}
[[ ${VER} == *-rc[1-9]* ]] && MV=${KV}.$((${VAR[2]}-1)) || MV=${KV}.${VAR[2]}
RMV=${KV}.${VAR[2]}
RC=$(grep -o rc[0-9]* <<<"${EV//-/ }")
GIT=$(grep -o git[0-9]* <<<"${EV//-/ }")
[[ -n $STABLE && -z $RC ]] && EV=".$STABLE$EV"
if [[ -n $STABLE && -n $RC ]]; then
	MV=${KV}.${VAR[2]}
	EV=".$STABLE$EV"
	STABLE=$((${STABLE}-1))
fi

# determine $BASE_DIR
if [[ $(id -u) != 0 ]]; then
	BASE_DIR="$(pwd)"
	PATCH_DIR="${BASE_DIR}/patches"
	DPKG_PATCH_DIR="${BASE_DIR}/linux-custom-patches-${VER}-${REVISION}"
else
	BASE_DIR="/usr/src"
	PATCH_DIR=${BASE_DIR}
	DPKG_PATCH_DIR="${BASE_DIR}/linux-custom-patches-${VER}-${REVISION}"
fi

# purely debugging purposes
function debug_parser () {
	echo "VER=$VER"
	echo "VAR=$VAR"
	echo "MV=$MV"
	echo "RMV=$RMV"
	echo "KV=$KV"
	echo "EV=$EV"
	echo "STABLE=$STABLE"
	echo "RC=$RC"
	echo "GIT=$GIT"
}

# <!-- functions adapted from kelmo
function patch_it () {
	case ${1} in
		*.gz)
			zcat ${1} | patch ${2} &>/dev/null
			;;
		*.bz2)
			bzcat ${1} | patch ${2} &>/dev/null
			;;
		*)
			patch ${2} < ${1} &>/dev/null
			;;
	esac
}

function do_patch () {
	if patch_it ${1} "-p1 --force --dry-run $PATCH_VERBOSITY"; then
		patch_it ${1} "${PATCH_VERBOSITY} -p1"
		ZIPME="$ZIPME ${1}"
		echo "OK"
	elif patch_it ${1} "-p0 --force --dry-run $PATCH_VERBOSITY"; then
		patch_it ${1} "${PATCH_VERBOSITY} -p0"
		ZIPME="$ZIPME ${1}"
		echo "OK"
	else
		echo "FAILED"
		exit 4
	fi
}
# -->

function clean_up () {
	# clean up
	echo "   > clean up, please wait"
	rm -rf	"${BASE_DIR}/linux-$VER" \
		"${BASE_DIR}/linux-$MV" \
		"$DPKG_PATCH_DIR"
}

function fetch_upstream_tarball () {
	echo "   > download the upstream kernel and patches"
	
	pushd ${BASE_DIR} &>/dev/null
		echo -ne "\t* downloading linux-$MV.tar.bz2 . . . "
		wget $WGET_OPTIONS "$KERNELMIRROR/v$KV/linux-$MV.tar.bz2"

		if [[ -f linux-$MV.tar.bz2 ]]; then
			echo "OK"
		
			# unpack kernel tarball
			echo -ne "\t   - unpacking linux-$MV.tar.bz2 . . . "
			tar -xjf "linux-$MV.tar.bz2" || exit 2
			mv "linux-$MV" "linux-$VER"
			echo "OK"
		else
			echo "FAILED"
			exit 2
		fi
	popd &>/dev/null
}

function fetch_and_apply_upstream_patches () {
	echo "   > fetch and apply upstream kernel patches"
	UPSTREAM_PATCHES=""
	[[ -n $STABLE && -z $RC ]] &&			UPSTREAM_PATCHES="$UPSTREAM_PATCHES $KERNELMIRROR/v$KV/patch-$MV.$STABLE.bz2"
	[[ -n $STABLE && -n $RC ]] &&			UPSTREAM_PATCHES="$UPSTREAM_PATCHES $KERNELMIRROR/people/gregkh/stable/patch-$MV.$(($STABLE + 1))-$RC.bz2"
	[[ -z $RC && -n $GIT && -z $STABLE ]] &&	UPSTREAM_PATCHES="$UPSTREAM_PATCHES $KERNELMIRROR/v$KV/snapshots/patch-$RMV-$GIT.bz2"
	[[ -n $RC && -z $STABLE ]] &&			UPSTREAM_PATCHES="$UPSTREAM_PATCHES $KERNELMIRROR/v$KV/testing/patch-$RMV-$RC.bz2"
	[[ -n "$RC" && -n $GIT && -z $STABLE ]] &&	UPSTREAM_PATCHES="$UPSTREAM_PATCHES $KERNELMIRROR/v$KV/snapshots/patch-$RMV-$RC-$GIT.bz2"

	mkdir -p ${PATCH_DIR}
	pushd ${PATCH_DIR} &>/dev/null
		for i in $UPSTREAM_PATCHES; do
			P_ARR=(${i//\// })
			set -- "${P_ARR[@]}"
			P_FILE=${!#}

			echo -ne "\t* downloading ${P_FILE} . . . "
			wget $WGET_OPTIONS ${i}
			if [[ -f ${P_FILE} ]]; then
				echo "OK"
				pushd "${BASE_DIR}/linux-$VER" &>/dev/null
					echo -ne "\t\t+ patching with ${P_FILE} . . . "
					do_patch ${PATCH_DIR}/${P_FILE}
				popd &>/dev/null
			else
				echo "FAILED"
				exit 3
			fi
		done
	popd &>/dev/null
}

# <!-- functions adapted from kelmo
function fetch_and_apply_patches () {
	if [[ ${PATCH[@]} ]]; then
		echo "   > fetch and apply custom patches"

		for P in ${PATCH[@]}; do
			# put url into array with -d/, patch name is last element
			P_ARR=(${P//\// })
			set -- "${P_ARR[@]}"
			P_FILE=${!#}
			echo -ne "\t* downloading ${P_FILE} . . . "

			# get patch
			mkdir -p ${PATCH_DIR}
			pushd ${PATCH_DIR} &>/dev/null
				wget ${WGET_OPTIONS} ${P}
				if [[ -f ${P_FILE} ]]; then
					echo "OK"
				else
					echo "FAILED"
					continue
				fi
			popd &>/dev/null

			echo -ne "\t\t+ patching with ${P_FILE} . . . "
			pushd ${BASE_DIR}/linux-${VER} &>/dev/null
				do_patch ${PATCH_DIR}/${P_FILE}
			popd &>/dev/null
		done
	fi
}

function fetch_custom_patches () {
	if [[ ${CUSTOM_URL[@]} ]]; then
		echo "   > fetch special custom patches"

		for P in ${CUSTOM_URL[@]}; do
			# put url into array with -d/, patch name is last element
			P_ARR=(${P//\// })
			set -- "${P_ARR[@]}"
			P_FILE=${!#}
			echo -ne "\t* downloading ${P_FILE} . . . "

			# get patch
			mkdir -p ${PATCH_DIR}
			pushd ${PATCH_DIR} &>/dev/null
				wget ${WGET_OPTIONS} ${P}
				if [[ -f ${P_FILE} ]]; then
					echo "OK"
					ZIPME="$ZIPME $PATCH_DIR/$P_FILE"
				else
					echo "FAILED"
					continue
				fi
			popd &>/dev/null
		done
	fi
}

function run_custom_commands () {
if [[ ${CUSTOM_CMD[@]} ]]; then
		echo "   > run custom commands"

		for P in "${CUSTOM_CMD[@]}"; do
			echo -ne "\t* executing $P . . . "
			pushd "${BASE_DIR}/linux-${VER}" &>/dev/null
			$P && echo "OK" || echo "FAILED"
			popd &>/dev/null
		done
	fi
}

# functions adapted from kelmo -->

function dpkg_patches () {
	[[ $ZIPME ]] || return
	[[ -n $DPKG_PATCH_DIR ]] || return
	[[ -x $(type -p dpkg-buildpackage) ]] || return
	[[ -x $(type -p fakeroot) ]] || return
	
	echo "   > create linux-custom-patches-${VER}_1_$(dpkg-architecture -qDEB_BUILD_ARCH).deb for custom patches"
	
	mkdir -p "$DPKG_PATCH_DIR"
	cp -r /usr/share/kanotix-kernelhacking/linux-custom-patches/* "$DPKG_PATCH_DIR/"

	for i in ${DPKG_PATCH_DIR}/debian/*; do
		sed -i "s/\%VER\%/${VER}/g;\
			s/\%REVISION\%/${REVISION}/g;\
			s/\%DEBFULLNAME\%/${DEBFULLNAME}/g;\
			s/\%DEBEMAIL\%/${DEBEMAIL}/g;\
			s/\%DATE\%/$(date --rfc-2822)/g" "$i"
	done

	cp "$0" "$DPKG_PATCH_DIR/linux-source-$VER.sh"
	chmod +x "$DPKG_PATCH_DIR/linux-source-$VER.sh"

	mkdir -p "$DPKG_PATCH_DIR/patches"
	for i in $ZIPME; do
		cp "$i" "$DPKG_PATCH_DIR/patches/"
	done

	pushd "$DPKG_PATCH_DIR" &>/dev/null
		echo -ne "\t* dpkg-buildpackage . . . "
		fakeroot dpkg-buildpackage -uc -us &> /dev/null
		if [[ $? -eq 0 ]]; then
			echo "OK"
		else
			echo "FAILED"
		fi
		
		rm -f ../linux-custom-patches-*.{dsc,changes,tar.gz}
	popd &>/dev/null
}

function zip_patches () {
	[[ $ZIPME ]] || return
	echo "   > create kernel-$VER-custom-patches.zip for custom patches"
	pushd ${BASE_DIR} &>/dev/null
		rm -f "${BASE_DIR}/kernel-$VER-custom-patches.zip"
		zip "kernel-$VER-custom-patches.zip" `echo $ZIPME | sed s%${BASE_DIR}/%%g` | sed s/[[:blank:]]adding\:/\\t\ \ \ -\ adding\:/g
		echo -e "\t             $(du -ah "kernel-$VER-custom-patches.zip" | awk '{print $1}' 2>/dev/null)"
	popd &>/dev/null
}

function enable_libata () {
	if [ -f "${BASE_DIR}/linux-$VER/drivers/scsi/libata-core.c" ]; then
		echo "   > enable libata for ATAPI devices"
		perl -pi -e 's|int atapi_enabled = 0;|int atapi_enabled = 1;|' "${BASE_DIR}/linux-$VER/drivers/scsi/libata-core.c"
	fi
}

function set_extraversion () {
	echo "   > set EXTRAVERSION"
	perl -pi -e "s/^(EXTRAVERSION).*/\1 = ${EV}/" "${BASE_DIR}/linux-$VER/Makefile"
}

function fixup_source () {
	echo "   > prepare source for existing kernel"
	[ -f "/boot/config-$VER" ] && cp "/boot/config-$VER" "${BASE_DIR}/linux-$VER/.config"
}

function linkup_source () {
	rm -rf "${BASE_DIR}/linux"
	ln -s "linux-$VER" ${BASE_DIR}/linux
}



####################
## int main(void) ##
####################

ZIPME=""
echo "### start linux-$VER ###"
#debug_parser
#exit 0
clean_up
fetch_upstream_tarball
fetch_and_apply_upstream_patches
fetch_and_apply_patches
#fetch_custom_patches
#run_custom_commands
dpkg_patches
zip_patches
#enable_libata
set_extraversion
fixup_source
linkup_source
echo "### linux-$VER finished ###"

exit 0

