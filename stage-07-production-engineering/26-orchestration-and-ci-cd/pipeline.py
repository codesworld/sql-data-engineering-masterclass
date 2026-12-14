# Local gate. No deployment or credentials in source control.
from pathlib import Path
import subprocess, sys
root = Path(__file__).resolve().parents[2]
tests = next(root.glob('stage-05*/17*/test_quality.py'))
subprocess.run([sys.executable,'-m','pytest','-q',str(tests)],check=True)
print('Fixture checks passed. Production publication still requires source reconciliation.')
