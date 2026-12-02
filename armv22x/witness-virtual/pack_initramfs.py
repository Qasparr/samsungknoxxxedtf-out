#!/usr/bin/env python3
# pack_initramfs.py — write a "newc" cpio initramfs from the staging tree,
# emitting /dev/console and /dev/null as archive metadata (device nodes the
# kernel materialises at unpack; the sandbox denies host mknod, and an
# archive entry needs no privilege — it is data, not a device).
# Usage: pack_initramfs.py <staging-dir> <out.gz>
import gzip
import os
import stat
import sys

root, out = sys.argv[1], sys.argv[2]
entries = []  # (name, mode, data-or-none, rdevmajor, rdevminor)
ino = 1


def add(name, mode, data=None, rmaj=0, rmin=0):
    global ino
    entries.append((name, mode, data, rmaj, rmin, ino))
    ino += 1


for dirpath, dirnames, filenames in os.walk(root):
    dirnames.sort()
    filenames.sort()
    rel = os.path.relpath(dirpath, root)
    if rel != ".":
        add(rel, stat.S_IFDIR | 0o755)
    for f in filenames:
        p = os.path.join(dirpath, f)
        name = os.path.normpath(os.path.join(rel, f)) if rel != "." else f
        st = os.lstat(p)
        mode = stat.S_IFREG | (st.st_mode & 0o777)
        with open(p, "rb") as fh:
            add(name, mode, fh.read())

# The two device nodes, as metadata only.
add("dev/console", stat.S_IFCHR | 0o600, None, 5, 1)
add("dev/null", stat.S_IFCHR | 0o666, None, 1, 3)

buf = bytearray()


def emit(name, mode, data, rmaj, rmin, ino):
    nameb = name.encode() + b"\0"
    fields = [ino, mode, 0, 0, 1, 0, len(data) if data else 0, 0, 0, rmaj, rmin,
              len(nameb), 0]
    hdr = "070701" + "".join("%08x" % f for f in fields)
    buf.extend(hdr.encode())
    buf.extend(nameb)
    while len(buf) % 4:
        buf.append(0)
    if data:
        buf.extend(data)
        while len(buf) % 4:
            buf.append(0)


for name, mode, data, rmaj, rmin, i in entries:
    emit(name, mode, data, rmaj, rmin, i)
emit("TRAILER!!!", 0, None, 0, 0, 0)
while len(buf) % 512:
    buf.append(0)

with gzip.open(out, "wb", compresslevel=9) as fh:
    fh.write(bytes(buf))
print("wrote", out, len(buf), "bytes uncompressed,", len(entries), "entries")
