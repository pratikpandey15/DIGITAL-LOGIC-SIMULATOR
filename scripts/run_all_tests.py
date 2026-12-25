#!/usr/bin/env python3
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

CATEGORIES = ["gates", "combinational", "arithmetic", "sequential", "fsm", "memory"]


def main():
    print("========================================")
    print("DIGITAL LOGIC SIMULATOR TEST SUITE")
    print("========================================")

    script = ROOT / "scripts" / "run_simulation.py"
    failed_categories = []

    for category in CATEGORIES:
        print(f"\nRunning {category} tests...")
        proc = subprocess.run([sys.executable, str(script), "--category", category], cwd=str(ROOT))
        if proc.returncode != 0:
            print(f"{category} tests failed with exit code {proc.returncode}")
            failed_categories.append(category)

    report_script = ROOT / "scripts" / "generate_report.py"
    print("\nGenerating summary report...")
    report_proc = subprocess.run([sys.executable, str(report_script)], cwd=str(ROOT), check=False)

    if failed_categories or report_proc.returncode != 0:
        if failed_categories:
            print(f"\nFailed categories: {', '.join(failed_categories)}")
        return 1

    print("\nAll configured tests completed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
