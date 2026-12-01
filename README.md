# Dolby Atmos for POCO F3 (alioth) — Android 14

Device tree for the Dolby Atmos stack on the Xiaomi POCO F3 / Redmi K40
(`alioth`, SM8250), running Android 14 (LineageOS 21).

## Content

| Path | Description |
|---|---|
| `XiaomiDolby/` | Settings UI (`co.aospa.dolby.xiaomi`), Quick Settings tile and boot receiver |
| `proprietary/vendor/bin/hw/vendor.dolby.hardware.dms@2.0-service` | HIDL `vendor.dolby.hardware.dms` v2.0 daemon (`IDms/default`) |
| `proprietary/vendor/lib64/` | DAP runtime: `libdlbdsservice.so`, `libdapparamstorage.so`, `libdeccfg.so`, `libdlbpreg.so`, `vendor.dolby.hardware.dms@2.0{,-impl}.so` |
| `proprietary/vendor/lib64/soundfx/` | Audio effect libraries: `libhwdap.so` (dap), `libswdap.so`, `libswgamedap.so` (gamedap), `libswvqe.so` (vqe), `libdlbvol.so` |
| `proprietary/vendor/etc/dolby/dax-default.xml` | DAX configuration read by the DAP library |
| `proprietary/vendor/etc/init/vendor.dolby.hardware.dms@2.0-service.rc` | Service init script |
| `sepolicy/vendor/` | Vendor SELinux policy for the DMS HAL |
| `vendor.dolby.hardware.dms@2.0-service.xml` | VINTF device manifest fragment for the HIDL HAL |
| `dolby.mk` | Product fragment (packages, blobs, properties, sepolicy) |

## Provenance

Derived from [swiitch-OFF-Lab/hardware_dolby](https://github.com/swiitch-OFF-Lab/hardware_dolby)
(the `sony-A17` branch provides the tree layout, the `A14` branch provides the
Android 14 blobs), with [ProjectCiRCLE-ROM/hardware_dolby](https://github.com/ProjectCiRCLE-ROM/hardware_dolby)
as a secondary reference.

Changes made for Android 14 / LineageOS 21 are listed in
`docs/adaptation-log.md` of the workspace root.

## Android 14 adaptations

* **Blobs**: the `A14` branch blobs are used (linked against VNDK v33
  `libstagefright_foundation-v33.so`). The `sony-A17` blobs target
  Android 16 (VNDK v36, Dolby Vision, AIDL C2, spatial audio) and cannot run
  on Android 14.
* **64-bit only**: the ROM is 64-bit only and the stock ROM ships no 32-bit
  `libdlbdsservice.so` / DMS daemon.
* **VNDK**: `libstagefright_foundation-v33` comes from
  `hardware/lineage/compat`; the plain `libstagefright_foundation.so` is
  installed by the VNDK v33 snapshot.
* **UI**: the upstream `geq/` (Equalizer) sub-app was dropped, it needs
  Jetpack Compose which LineageOS 21 does not ship. The remaining UI uses the
  Android 14 SettingsLib modules (`SettingsLibTile`,
  `SettingsLibSettingsTheme`, `SettingsLibMainSwitchPreference`,
  `SettingsLibCollapsingToolbarBaseActivity`) instead of the Android 16
  `SettingsLib` / `SpaLib` bundles.
* **Properties**: `vendor.audio.dolby.ds2.*` is left at the stock value
  (`false`), the DS2 offload path is not enabled on this SoC.
* **DAX configuration**: `dax-default.xml` and `ro.vendor.dolby.dax.version`
  are the stock ones of this device (`DAX3_3.6.1.6_r1`), the upstream ones
  are tuned for other hardware.

## Not included

* Dolby Digital Plus / AC-4 content decoders
  (`libstagefright_soft_ddpdec.so`, `libstagefright_soft_ac4dec.so`,
  `libstagefrightdolby.so`, `media_codecs_dolby_audio.xml`)
* Dolby Vision, AIDL `vendor.dolby.media.c2`, spatial audio
  (`libspatializerparamstorage.so`, `libswspatializer.so`)
* `DaxUI` / `daxService` system apps (replaced by `XiaomiDolby`)

## License

The upstream sources are licensed under the Apache License 2.0; the blobs are
proprietary and are redistributed as-is for the alioth device.
