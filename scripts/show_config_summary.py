#!/usr/bin/env python3
from configparser import ConfigParser
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RUNS = ("list_recursive_atomic", "list_recursive_o3")

for run in RUNS:
    config = ConfigParser(interpolation=None)
    config.read(ROOT / "results" / run / "config.ini")
    print(f"===== {run} =====")
    print(f"memory mode       : {config['system']['mem_mode']}")
    print(f"memory range      : {config['system']['mem_ranges']}")
    print(f"system clock tick : {config['system.clk_domain']['clock']}")
    print(f"CPU clock tick    : {config['system.cpu_clk_domain']['clock']}")
    print(f"memory object     : {config['system.mem_ctrls']['type']}")
    print()
