#!/usr/bin/env python3
from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RESULTS_DIR = ROOT / "results"


def load_results():
    records = []
    if not RESULTS_DIR.exists():
        return records

    for path in sorted(RESULTS_DIR.glob("*.txt")):
        lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        status = "UNKNOWN"

        for line in reversed(lines):
            upper_line = line.upper()
            if "STATUS" in upper_line:
                raw = line.split(":", 1)[-1].strip().upper() if ":" in line else upper_line
                if "FAIL" in raw:
                    status = "FAIL"
                elif "PASS" in raw:
                    status = "PASS"
                break
            if upper_line.startswith("PASS") or " PASS" in upper_line:
                status = "PASS"
                break
            if upper_line.startswith("FAIL") or " FAIL" in upper_line:
                status = "FAIL"
                break

        records.append((path.stem, status))
    return records


def main():
    records = load_results()
    if not records:
        print("No simulation results found in results/.")
        return 1

    print("========================================")
    print("DIGITAL LOGIC SIMULATOR REPORT")
    print("========================================")
    print(f"{'Category':<20}Status")
    print("----------------------------------------")
    for name, status in records:
        print(f"{name:<20}{status}")

    passed = sum(1 for _, status in records if status == "PASS")
    failed = sum(1 for _, status in records if status == "FAIL")
    unknown = sum(1 for _, status in records if status == "UNKNOWN")

    print("========================================")
    print(f"Passed : {passed}")
    print(f"Failed : {failed}")
    if unknown:
        print(f"Unknown: {unknown}")
    print("========================================")

    return 1 if (failed > 0 or unknown > 0) else 0


if __name__ == "__main__":
    raise SystemExit(main())
