#!/usr/bin/env python3
"""Run renderer-dependent Godot checks without a visible macOS window.

Linux callers already use xvfb-run. macOS has no equivalent display wrapper for
Godot's OpenGL driver, and minimizing a window makes Godot stop rendering, so
this helper activates and hides the app before its window is ordered front.
The window remains a real rendering surface, keeping draw-call and GPU metrics
meaningful, but it never appears over the developer's desktop.
"""
from __future__ import annotations

import argparse
import os
import subprocess
import sys
import tempfile
import time
from pathlib import Path


def _visible_render_requested() -> bool:
    return os.environ.get("ART_QA_VISIBLE_RENDER", "").strip().lower() in {
        "1",
        "true",
        "yes",
        "on",
    }


def _run_hidden_macos(
    cmd: list[str], cwd: Path, timeout: int
) -> tuple[int, str] | None:
    try:
        from AppKit import (  # type: ignore[import-not-found]
            NSApplicationActivateIgnoringOtherApps,
            NSRunningApplication,
        )
    except Exception:
        return None

    with tempfile.TemporaryFile() as output:
        proc = subprocess.Popen(
            cmd,
            cwd=str(cwd),
            stdout=output,
            stderr=subprocess.STDOUT,
        )
        started = time.monotonic()
        application = None
        activated = False
        hide_requested = False
        last_hide_attempt = 0.0
        timed_out = False
        while proc.poll() is None:
            elapsed = time.monotonic() - started
            if elapsed > timeout:
                timed_out = True
                proc.kill()
                break
            if application is None:
                application = (
                    NSRunningApplication.runningApplicationWithProcessIdentifier_(
                        proc.pid
                    )
                )
            if application is not None:
                # Activation is what allows the running app to accept a hide
                # request during its launch window. It is requested before the
                # first window is ordered front, so the frontmost app stays put.
                if not activated and elapsed >= 0.25:
                    application.activateWithOptions_(
                        NSApplicationActivateIgnoringOtherApps
                    )
                    activated = True
                if not hide_requested and elapsed >= 0.45:
                    application.hide()
                    hide_requested = True
                    last_hide_attempt = elapsed
                elif hide_requested and elapsed - last_hide_attempt >= 0.1:
                    # A hide request made before launch finishes can be refused.
                    # Repeating it lands before the first window is shown.
                    application.hide()
                    last_hide_attempt = elapsed
            time.sleep(0.01)
        returncode = proc.wait()
        output.seek(0)
        text = output.read().decode("utf-8", errors="replace")
    if timed_out:
        raise subprocess.TimeoutExpired(cmd, timeout, output=text)
    return returncode, text


def run_rendered(
    cmd: list[str], cwd: str | Path, timeout: int = 240
) -> tuple[int, str]:
    """Run a renderer-dependent command and return ``(returncode, output)``."""
    if sys.platform == "darwin" and not _visible_render_requested():
        hidden = _run_hidden_macos(cmd, Path(cwd), timeout)
        if hidden is not None:
            return hidden
        print(
            "quiet_render: AppKit/PyObjC unavailable; "
            "the rendered check will open a normal window",
            file=sys.stderr,
        )
    proc = subprocess.run(
        cmd, cwd=str(cwd), capture_output=True, text=True, timeout=timeout
    )
    output = (proc.stdout or "") + ("\n" + proc.stderr if proc.stderr else "")
    return int(proc.returncode), output.strip()


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Run a renderer-dependent Godot command without a visible macOS window."
    )
    parser.add_argument("--timeout", type=int, default=900)
    parser.add_argument("--cwd", default=os.getcwd())
    parser.add_argument("command", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    command = list(args.command)
    if command and command[0] == "--":
        command = command[1:]
    if not command:
        parser.error("provide the renderer-dependent command after --")
    returncode, output = run_rendered(command, args.cwd, args.timeout)
    if output:
        print(output)
    return returncode


if __name__ == "__main__":
    raise SystemExit(main())
