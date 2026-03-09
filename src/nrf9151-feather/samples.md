# Samples

All samples can be found in the [nRF9160 Feather Samples & Drivers repository](https://github.com/circuitdojo/nrf9160-feather-examples-and-drivers).

## Included samples:

- accelerometer
- accelerometer_zbus
- active_sleep
- at_client
- battery
- blinky
- bme280
- button
- deep_sleep
- direct_i2c_access
- external_flash
- external_rtc
- external_rtc_time_sync
- gps
- https
- led_pwm
- mfw_update
- sms
- temperature_sensor
- usb_detect

## DECT NR+ Samples

The nRF9151 supports DECT NR+ (Digital Enhanced Cordless Telecommunications New Radio), a license-free radio standard. Nordic provides two samples in the NCS repository under `nrf/samples/dect/dect_phy/`:

- **`hello_dect`** — minimal example that transmits a DECT NR+ beacon. Good starting point for understanding the PHY layer API.
- **`dect_shell`** — interactive shell for testing DECT NR+ functionality. Lets you configure channels, transmit/receive packets, and inspect PHY parameters at runtime.

To build the shell sample for the nRF9151 Feather:

```bash
west build -b circuitdojo_feather_nrf9151 nrf/samples/dect/dect_phy/dect_shell
```

> **Note:** DECT NR+ and LTE cannot be active simultaneously on the nRF9151. Make sure the modem is in offline mode (`AT+CFUN=0`) before using DECT NR+.

## External samples:

- [Serial Modem](https://github.com/circuitdojo/ncs-serial-modem) - used for controlling the nRF9151 via UART from another application processor.
- [Asset Tracker Template](https://github.com/circuitdojo/asset-tracker-template) - template for common use case of asset tracking provided by Nordic.

Both of these samples can be setup the same way it's done in the [Setup using Circuit Dojo Zephyr Tools.](/nrf9151-feather/sdk-setup-ui.md#init-the-repo) Instead of using the `nfed` repository address, use the git addresses for the specific sample you want to download & use.
