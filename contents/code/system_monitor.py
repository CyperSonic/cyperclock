#!/usr/bin/env python3
import json
import shutil
import time
from pathlib import Path

def read_cpu():
    try:
        values = list(map(int, Path("/proc/stat").read_text().splitlines()[0].split()[1:]))
        idle = values[3] + (values[4] if len(values) > 4 else 0)
        total = sum(values)
        return total, idle
    except (OSError, ValueError, IndexError):
        return None, None

def read_memory():
    try:
        info = {}
        for line in Path("/proc/meminfo").read_text().splitlines():
            key, value = line.split(":", 1)
            info[key] = int(value.strip().split()[0])

        total = info["MemTotal"]
        available = info.get("MemAvailable", info.get("MemFree", 0))
        used = total - available

        return {
            "total_mb": round(total / 1024),
            "used_mb": round(used / 1024),
            "usage_percent": round(used / total * 100, 1)
        }
    except (OSError, ValueError, KeyError, ZeroDivisionError):
        return None

def read_temperature():
    paths = list(Path("/sys/class/thermal").glob("thermal_zone*/temp"))

    for path in paths:
        try:
            value = int(path.read_text().strip())
            temperature = value / 1000 if value > 1000 else value
            if 0 < temperature < 120:
                return round(temperature, 1)
        except (OSError, ValueError):
            continue

    return None

def read_uptime():
    try:
        return round(float(Path("/proc/uptime").read_text().split()[0]))
    except (OSError, ValueError, IndexError):
        return None


def read_disk():
    try:
        usage = shutil.disk_usage("/")
        return {
            "total_gb": round(usage.total / (1024 ** 3), 1),
            "used_gb": round(usage.used / (1024 ** 3), 1),
            "free_gb": round(usage.free / (1024 ** 3), 1),
            "usage_percent": round(usage.used / usage.total * 100, 1)
        }
    except OSError:
        return None

def main():
    previous_total, previous_idle = read_cpu()
    time.sleep(0.5)
    current_total, current_idle = read_cpu()

    cpu = None
    if None not in (previous_total, previous_idle, current_total, current_idle):
        total_delta = current_total - previous_total
        idle_delta = current_idle - previous_idle
        if total_delta > 0:
            cpu = round((1 - idle_delta / total_delta) * 100, 1)

    result = {
        "cpu_percent": cpu,
        "memory": read_memory(),
        "disk": read_disk(),
        "temperature_c": read_temperature(),
        "uptime_seconds": read_uptime()
    }

    print(json.dumps(result))

if __name__ == "__main__":
    main()
