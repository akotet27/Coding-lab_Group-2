import sys
import time
from datetime import datetime


def simulate_temperature():
    devices = ['TEMP1', 'TEMP2']
    while True:
        for device in devices:
            timestamp = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            value = 36 + round(2 * (0.5 + 0.5 * time.time() %
                               1), 1)  # Simulated temperature
            with open('hospital_data/active_logs/temperature.log', 'a') as f:
                f.write(f'{timestamp} {device} {value}\n')
        time.sleep(2)


if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'start':
        simulate_temperature()
    else:
        print('Usage: python3 temperature_recorder.py start')
