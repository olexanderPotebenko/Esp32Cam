https://jomjol.github.io/AI-on-the-edge-device-docs/datasheets/Camera.ov2640_ds_1.8_.pdf

# Profiles

## JPEG diagnosis

`CAMERA_JPEG_DRAM_TEST` in `board_config.h` currently enables QVGA capture
with a single frame buffer in internal DRAM. Set it to `0` after diagnosis
to restore normal PSRAM allocation and resolution selection.

The `jpeg-stable` profile pins Arduino-ESP32 3.3.12 for comparison with the
globally installed 4.0.0-RC1. Arduino CLI installs profile dependencies in
isolated storage. The ordinary build still uses the globally installed core.

Close the serial monitor before uploading:

```sh
arduino-cli compile --profile jpeg-stable --upload
arduino-cli monitor
```

The boot log prints the Arduino-ESP32 and ESP-IDF versions. Keep the same
camera settings for the version comparison; this is a diagnostic build,
not a confirmed fix.

## Debug

arduino-cli compile --profile dev
arduino-cli upload --profile dev

# Index Page

Index html page stores in index_html.h file as compressed byte array
To generate new index_html.h file use `/bin/sh html2progmem.sh` command

# Notes

Observed on 4.0.0-RC1:

- Corruption affects single JPEG captures as well as streaming.
- Sensor color bars are also corrupted; lowering XCLK and PCLK did not
  eliminate the problem. Clock settings and color bars were restored.
- QVGA with an internal DRAM frame buffer still produced corruption.
  In one three-frame color-bar sample, `djpeg` reported `premature end of
  data segment` for one frame. That file had both JPEG start/end markers
  and was only 5391 bytes, so checking markers alone does not validate it.

If corruption persists on the stable core, inspect the camera ribbon and
connector with power disconnected and compare with another OV2640 module
if available. The evidence so far does not establish a specific hardware
fault or driver regression.
