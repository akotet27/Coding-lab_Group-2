import sys
import time
from datetime import datetime


def simulate_heart_rate():
    devices = ['HRM1', 'HRM2']
    while True:
        for device in devices:
            timestamp = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            value = 60 + int(40 * (0.5 + 0.5 * time.time() %
                             1))  # Simulated heart rate
            with open('hospital_data/active_logs/heart_rate.log', 'a') as f:
                f.write(f'{timestamp} {device} {value}\n')
        time.sleep(2)


if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'start':
        simulate_heart_rate()
    else:
        print('Usage: python3 heart_rate_monitor.py start')
