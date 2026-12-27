import asyncio
import os
from aioesphomeapi import APIClient, SensorInfo, SensorState
from dotenv import load_dotenv

load_dotenv()

BOARD_ADDRESS = os.environ["BOARD_ADDRESS"] 
BOARD_KEY = os.environ["BOARD_KEY"]
BOARD_PORT = 6053

async def main():
    board = APIClient(BOARD_ADDRESS, BOARD_PORT, noise_psk=BOARD_KEY)
    await board.connect(login=True)
    print("Connected!")

    entities, _ = await board.list_entities_services()
    sensors = {e.key: e for e in entities if isinstance(e, SensorInfo)}

    def on_value(state):
        if not isinstance(state, SensorState) or state.missing_state:
            return
        sensor = sensors[state.key]
        print(f"{sensor.name}: {state.state:.1f} {sensor.unit_of_measurement}")

    board.subscribe_states(on_value)
    try:
        await asyncio.Event().wait()
    finally:
        await board.disconnect()


try:
    asyncio.run(main())
except KeyboardInterrupt:
    print("Stopped")

