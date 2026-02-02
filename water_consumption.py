import sys
import time
from datetime import datetime


def simulate_water_usage():
    devices = ['WTR1']
    while True:
        for device in devices:
            timestamp = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            value = round(0.5 + 2 * (time.time() % 1),
                          2)  # Simulated water usage
            with open('hospital_data/active_logs/water_usage.log', 'a') as f:
                f.write(f'{timestamp} {device} {value}\n')
        time.sleep(2)


if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'start':
        simulate_water_usage()
    else:
        print('Usage: python3 water_consumption.py start')
