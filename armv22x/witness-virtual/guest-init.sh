#!/bin/busybox sh
# =============================================================================
# /init — the VIRTUAL WITNESS guest init (initramfs)
#
# WHAT THIS DOES, AND NOTHING ELSE:
#   1. Mounts proc/sys/dev inside the virtual device.
#   2. Prints the device's own presented state: uname, /proc/cpuinfo entire,
#      the virtio bus as the guest sees it.
#   3. Builds the guest's OWN /system/lib64 tree, scenario by scenario, and
#      runs the ARMv22X selector (a byte-identical copy of the sealed
#      init.lex_abi.sh) against the guest's REAL /proc/cpuinfo and REAL /
#      at the selector's DEFAULTS — LEX_ABI_CPUINFO, LEX_ABI_ROOT and
#      LEX_ABI_NO_FLOOR are unset for every seating run, so the testimony
#      the selector weighs is the virtual device's own, not a fixture's.
#      (The single refusal run sets the documented test hook, and says so.)
#   4. Powers off.
#
# The structured sections are delimited by === markers so the host can cut
# the witness set out of the raw serial log without editing it.
# =============================================================================
/bin/busybox --install -s /bin
mount -t proc proc /proc
mount -t sysfs sysfs /sys
mount -t devtmpfs devtmpfs /dev 2>/dev/null
export PATH=/bin

echo "=== VIRTUAL WITNESS: GUEST BOOTED ==="
echo "--- uname (guest) ---"
uname -a
echo "--- /proc/cpuinfo (entire, as presented by the virtual device) ---"
cat /proc/cpuinfo
echo "--- end /proc/cpuinfo ---"
echo "--- virtio transport and drivers: loaded from the matched kernel modules ---"
echo "(virtio core and virtio_ring are built into this kernel; the transport"
echo " and device drivers are modules, carried in this initramfs from the"
echo " same kernel build, 6.1.0-50-arm64)"
for m in virtio_mmio failover net_failover virtio_net virtio-rng virtio_blk; do
    if insmod /lib/modules/$m.ko 2>/tmp/insmod.err; then
        echo "insmod $m.ko: OK"
    else
        echo "insmod $m.ko: FAILED - $(cat /tmp/insmod.err)"
    fi
done
echo "--- virtio bus, as the guest sees it ---"
for d in /sys/bus/virtio/devices/*; do
    [ -e "$d" ] || continue
    echo "device: $d"
    echo "  vendor: $(cat $d/vendor 2>/dev/null) device-id: $(cat $d/device 2>/dev/null)"
    if [ -e "$d/driver" ]; then
        echo "  driver: $(basename $(readlink $d/driver))"
    else
        echo "  driver: none bound"
    fi
done
echo "--- block devices (guest) ---"
ls /sys/block
echo "--- network interfaces (guest) ---"
ls /sys/class/net
ip link 2>/dev/null | grep -E "^[0-9]+:" || true
echo "--- selector under test ---"
echo "path: /witness/init.lex_abi.sh (byte-identical copy of the sealed selector)"
sha256sum /witness/init.lex_abi.sh
echo "environment for seating runs: LEX_ABI_CPUINFO, LEX_ABI_ROOT, LEX_ABI_NO_FLOOR all UNSET (selector defaults: /proc/cpuinfo, root /)"

run_case() {
    echo "=== WITNESS RUN: $1 ==="
    echo "--- /system tree for this run (guest's real /) ---"
    ls -laR /system
    echo "--- selector output ---"
    bash /witness/init.lex_abi.sh
    echo "SELECTOR_EXIT=$?"
    echo "=== END WITNESS RUN: $1 ==="
}

mkdir -p /system/lib64/armv22x /system/lib64/armv9x /system/lib64/armv8x
run_case "A: full tree (armv22x + armv9x + armv8x seated)"

rmdir /system/lib64/armv22x
run_case "B: armv22x unseated (armv9x + armv8x seated)"

rmdir /system/lib64/armv9x
run_case "C: armv9x unseated (armv8x only) - the Tier 3 coordinate"

rmdir /system/lib64/armv8x
run_case "D: no tier directories (floor)"

echo "=== WITNESS RUN: E: refusal (test hook LEX_ABI_NO_FLOOR=1, bare tree) ==="
LEX_ABI_NO_FLOOR=1 bash /witness/init.lex_abi.sh
echo "SELECTOR_EXIT=$?"
echo "=== END WITNESS RUN: E ==="

echo "=== VIRTUAL WITNESS: COMPLETE ==="
sync
poweroff -f
