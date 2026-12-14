"""Run with python3 tests/check_install.py; Docker is stubbed, no containers start."""
import os
from pathlib import Path
import re
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
message = "Open http://localhost:8840 and sign in as admin with the password in .env"


def compose_lines(text):
    return [line.split("#", 1)[0].rstrip() for line in text.splitlines()
            if line.split("#", 1)[0].strip()]


with tempfile.TemporaryDirectory() as temporary:
    work = Path(temporary)
    docker = work / "docker"
    docker.write_text("#!/bin/sh\nexit 0\n")
    docker.chmod(0o700)
    for index, key in enumerate(("", "test-site-key")):
        directory = work / f"site-{index}"
        env = dict(os.environ, PATH=f"{work}:{os.environ['PATH']}",
                   SHERFLOW_DIR=str(directory), SHERFLOW_HUB_KEY=key)

        def install():
            return subprocess.run(["sh", str(root / "install.sh")], env=env,
                                  check=True, capture_output=True, text=True).stdout

        output = install()
        config = directory / ".env"
        values = dict(line.split("=", 1) for line in config.read_text().splitlines())
        assert set(values) == {"SHERFLOW_HUB_KEY", "SHERFLOW_PASSWORD"}
        assert values["SHERFLOW_HUB_KEY"] == key
        assert re.fullmatch("[a-z0-9]{16}", values["SHERFLOW_PASSWORD"])
        assert config.stat().st_mode & 0o777 == 0o600
        assert output.count(message) == 1
        assert values["SHERFLOW_PASSWORD"] not in output
        generated = (directory / "docker-compose.yml").read_text()
        assert compose_lines(generated) == compose_lines((root / "docker-compose.yml").read_text())
        powershell = (root / "install.ps1").read_text().split("@'\n", 1)[1].split("\n'@", 1)[0]
        assert compose_lines(generated) == compose_lines(powershell)

        # Reruns preserve contents, permissions and modification time, even for an empty file.
        if index == 0:
            config.write_text("")
        config.chmod(0o640)
        before = (config.read_bytes(), config.stat().st_mode, config.stat().st_mtime_ns)
        env["SHERFLOW_HUB_KEY"] = "replacement-test-key"
        assert install().count(message) == 1
        assert before == (config.read_bytes(), config.stat().st_mode, config.stat().st_mtime_ns)

print("Installer checks passed (Docker stubbed).")
