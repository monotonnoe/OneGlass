"""Packs base/ (manifest, resources, assets) and classes.dex into an unsigned APK, in the
original module's order: resources.arsc and assets stored uncompressed, the rest deflated."""
import sys, zipfile, os

base, dex, out = sys.argv[1], sys.argv[2], sys.argv[3]
entries = [
    ('AndroidManifest.xml', os.path.join(base, 'AndroidManifest.xml'), zipfile.ZIP_DEFLATED),
    ('assets/xposed_init', os.path.join(base, 'assets', 'xposed_init'), zipfile.ZIP_STORED),
    ('resources.arsc', os.path.join(base, 'resources.arsc'), zipfile.ZIP_STORED),
    ('classes.dex', dex, zipfile.ZIP_DEFLATED),
]
# Glass by Owegv GPU SDK (optional 4th argument, a folder): its encrypted resources and licence
# go to assets/, the native library to lib/arm64-v8a/, all stored so the module ClassLoader can
# map the library straight from the APK (zipalign -P 16 page-aligns it).
gpu = sys.argv[4] if len(sys.argv) > 4 else None
if gpu and os.path.isdir(gpu):
    for name, arc in (('glass-gpu.bin', 'assets/glass-gpu.bin'),
                      ('gpu-license.json', 'assets/gpu-license.json'),
                      ('libowegv_gpu_glass.so', 'lib/arm64-v8a/libowegv_gpu_glass.so')):
        path = os.path.join(gpu, name)
        if os.path.isfile(path):
            entries.append((arc, path, zipfile.ZIP_STORED))
with zipfile.ZipFile(out, 'w') as z:
    for name, path, method in entries:
        info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
        info.compress_type = method
        with open(path, 'rb') as f:
            z.writestr(info, f.read())
