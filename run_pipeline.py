
import subprocess
import sys

print("================================")
print("STARTING RETAIL DATA PIPELINE")
print("================================")

steps = [
    "scripts/clean_data.py",
    "scripts/load_data.py"
]

for step in steps:
    print(f"\nRunning: {step}")

    result = subprocess.run([sys.executable, step])

    if result.returncode != 0:
        print(f"PIPELINE FAILED at {step}")
        sys.exit(1)

print("\n================================")
print("PIPELINE COMPLETED SUCCESSFULLY!")
print("================================")
