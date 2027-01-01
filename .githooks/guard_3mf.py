#!/usr/bin/env python3
"""Skip oversized 3MF blobs at commit time and guard outgoing history.

For each clone using the default hooks directory, install with Python 3.10+
and Git from the repository root. Check for existing hooks first, then run

    install -m 755 .githooks/guard_3mf.py .git/hooks/pre-commit
    install -m 755 .githooks/guard_3mf.py .git/hooks/pre-push

Repeat after updating this file. Working copies stay visible in git status
so they are eligible for a later commit if they shrink to 100 MB or less.
"""

import os
from pathlib import Path
import subprocess
import sys

LIMIT = 100_000_000


def git(*args, data=b""):
    return subprocess.check_output(["git", *args], input=data)


def oversized(diff):
    # Raw NUL-delimited records contain original and new modes and object IDs.
    # Inspect the actual blobs, even if the files have changed since git add.
    entries = iter(diff.split(b"\0"))
    models = []
    for meta in entries:
        if not meta:
            continue
        path = next(entries)
        old_mode, mode, old_id, oid, status = meta[1:].split()
        if path.lower().endswith(b".3mf") and mode.startswith(b"100"):
            models.append((oid, path, old_mode, old_id))
    if not models:
        return []
    ids = dict.fromkeys(item[0] for item in models)
    sizes = git("cat-file", "--batch-check=%(objectsize)",
                data=b"\n".join(ids) + b"\n").splitlines()
    by_id = dict(zip(ids, map(int, sizes), strict=True))
    return [item for item in models if by_id[item[0]] > LIMIT]


OPTIONS = ["--raw", "-z", "--no-abbrev", "--no-renames", "--diff-filter=AMT"]


def pre_commit():
    large = oversized(git("diff", "--cached", *OPTIONS, "--"))
    if not large:
        return
    # Restore just the affected index entries. Mode 000000 removes a new
    # entry. Never write to the working tree or replace a file with a stub.
    restore = bytearray()
    for _, path, old_mode, old_id in large:
        restore += old_mode + b" " + old_id + b"\t" + path + b"\0"
        print(f"Skipping 3MF over 100 MB: {os.fsdecode(path)!r}", file=sys.stderr)
    git("update-index", "-z", "--index-info", data=restore)
    if not git("diff", "--cached", "--name-only", "-z", "--"):
        sys.exit("No other changes to commit. Local files were left untouched.")


def pre_push():
    tips, bases = set(), set()
    new_ref = False
    for line in sys.stdin.buffer:
        _, local, _, remote = line.split()
        if not local.strip(b"0"):  # ref deletion
            continue
        tips.add(local)
        if remote.strip(b"0"):
            bases.add(remote)
        else:
            new_ref = True
    if not tips:
        return
    # Scan every outgoing commit, including files added and later deleted.
    # For new branches, exclude history known on this remote.
    revisions = sorted(tips) + [b"^" + base for base in sorted(bases)]
    remote_name = sys.argv[1]
    args = ["rev-list", "--stdin"]
    if new_ref and remote_name in git("remote").decode(errors="replace").splitlines():
        args.extend(["--not", "--remotes=" + remote_name, "--not"])
    commits = git(*args, data=b"\n".join(revisions) + b"\n")
    if not commits:
        return
    diff = git("diff-tree", "--stdin", "--root", "-r", "-m",
               "--no-commit-id", *OPTIONS, data=commits)
    paths = {path for _, path, _, _ in oversized(diff)}
    if paths:
        for path in sorted(paths):
            print(f"3MF over 100 MB in outgoing history: {os.fsdecode(path)!r}",
                  file=sys.stderr)
        sys.exit("Push stopped. Remove oversized 3MF files from unpublished commits.")


if __name__ == "__main__":
    hook = Path(sys.argv[0]).name
    if hook == "pre-commit":
        pre_commit()
    elif hook == "pre-push":
        pre_push()
    else:
        sys.exit("Install this script as pre-commit and pre-push in the Git hooks directory.")
