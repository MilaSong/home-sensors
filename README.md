# Smart home project

A self-hosted sensor board that measures various indicators in the room. 

## Components

So far these sensors are integrated:

| Part | What it does |
|---|---|
| ESP32-C3 SuperMini | Reads the sensors, connects to Wi-Fi |
| SHT40 | Temperature and humidity |
| BH1750 (GY-302) | Light level in lux |
| SCD4x | CO₂ in ppm |

## Schematics

The board connection schematics for 3 sensors (SHT40, BH1750 and SCD4x). 
 
![Board layout, front and back](img/board-layout.svg)

| Front | Back |
|---|---|
| ![Front of the board](img/front.JPG) | ![Back of the board](img/back.JPG) |


## How to run

The board's config is in [`esp_config.yml`](esp_config.yml). You need [ESPHome Device Builder](https://esphome.io/) and [uv](https://docs.astral.sh/uv/).
 
1. Create a device in ESPHome, paste in the config and set your own Wi-Fi details and keys.
2. Download the firmware in **factory format** and install it over USB:
 
   ```bash
   uvx esptool --port YOUR_PORT write-flash 0x0 YOUR_FIRMWARE.factory.bin
   ```
 
3. Tap `RST` on the board and open `http://BOARD_IP` to see the live values.
 
For a board without a CO₂ sensor, remove the `scd4x` part. Later updates work over Wi-Fi.

### 2. Run the collector
 
1. In `main.py`, set `BOARD_ADDRESS` to the board's IP address.
2. Create `.env` with the same API key as in the firmware (check the `.env.example`).
3. Start it:
 
   ```bash
   uv run main.py
   ```
 
It prints a line for each new value, for example `Temperature: 24.4 °C`. Press `Ctrl+C` to stop.

