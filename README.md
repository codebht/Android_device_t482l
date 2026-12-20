# Acer One 8 T4-82L (`t482l`) - LineageOS 17.1 (Android 10)

Draft device tree for the stock Linux 4.9.190 kernel base (`ikaris375/acer-one-8-t482l-kernel-4.9`) with the stock Android 10 vendor.

Before building:
1. `dtb/acer_t482l.dtb`  - put the stock boot DTB here.
2. `prebuilt/Image.gz`   - kernel built from the 4.9 repo.
3. `vendor/acer/AcerOne8T482L` - vendor blobs extracted from the stock Android 10 `vendor.img`
   (exclude `vendor/etc/fstab.*`, `vendor/etc/vintf/manifest.xml`, `vendor/etc/selinux/*`, `vendor/build.prop`; include `vendor/etc/vintf/manifest/*.xml`).
4. Flash vbmeta, vbmeta_system and vbmeta_vendor with verification disabled.
