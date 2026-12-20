#!/usr/bin/env python3
"""Install the repo's Zed config into ~/.config/zed, or capture the live config back into the repo.

install [example ...]  core + the named examples, merged, paths filled in
capture                live config split back into core/ and examples/<name>/
"""
import json
import os
import shutil
import sys
import time

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
HOME = os.path.expanduser("~")
ZED_CONFIG = os.path.join(HOME, ".config", "zed")
ARRAY_FILES = ["tasks.json", "debug.json", "keymap.json"]
CORE = os.path.join(REPO, "core")
EXAMPLES = os.path.join(REPO, "examples")


def expand(text):
    return text.replace("$ZED_GOLAND", REPO).replace("$HOME", HOME)


def tokenize(text):
    return text.replace(REPO, "$ZED_GOLAND").replace(HOME, "$HOME")


def read_json(path):
    with open(path) as f:
        return json.load(f)


def write_text(path, text):
    with open(path, "w") as f:
        f.write(text)


def dump(name, value):
    if name == "tasks.json":
        return "[\n" + ",\n".join("  " + json.dumps(task) for task in value) + "\n]\n"
    return json.dumps(value, indent=2) + "\n"


def backup(path):
    if os.path.exists(path) and not os.path.islink(path):
        shutil.copy2(path, f"{path}.bak.{int(time.time())}")


def example_dir(name):
    path = os.path.join(EXAMPLES, name)
    if not os.path.isdir(path):
        sys.exit(f"unknown example: {name}")
    return path


def merged(name, examples):
    value = read_json(os.path.join(CORE, name))
    for example in examples:
        path = os.path.join(example_dir(example), name)
        if os.path.exists(path):
            value = value + read_json(path)
    return value


def install(examples):
    os.makedirs(ZED_CONFIG, exist_ok=True)
    for name in ["settings.json"] + ARRAY_FILES:
        value = read_json(os.path.join(CORE, name)) if name == "settings.json" else merged(name, examples)
        target = os.path.join(ZED_CONFIG, name)
        backup(target)
        write_text(target, expand(dump(name, value)))
    print(f"installed core{''.join(' + ' + e for e in examples)} into {ZED_CONFIG}")


def owner(entry, examples):
    text = json.dumps(entry)
    for example in examples:
        if example in text:
            return example
    return None


def split_items(items, examples):
    parts = {None: []}
    for example in examples:
        parts[example] = []
    for item in items:
        parts[owner(item, examples)].append(item)
    return parts


def split_keymap(blocks, examples):
    parts = {key: [] for key in [None] + examples}
    for block in blocks:
        by_owner = {key: {} for key in parts}
        for key, action in block["bindings"].items():
            by_owner[owner(action, examples)][key] = action
        for key, bindings in by_owner.items():
            if bindings:
                parts[key].append({**block, "bindings": bindings})
    return parts


def capture():
    examples = sorted(name for name in os.listdir(EXAMPLES) if os.path.isdir(os.path.join(EXAMPLES, name)))
    settings = read_json(os.path.join(ZED_CONFIG, "settings.json"))
    write_text(os.path.join(CORE, "settings.json"), tokenize(dump("settings.json", settings)))
    for name in ARRAY_FILES:
        live = read_json(os.path.join(ZED_CONFIG, name))
        parts = split_keymap(live, examples) if name == "keymap.json" else split_items(live, examples)
        write_text(os.path.join(CORE, name), tokenize(dump(name, parts[None])))
        for example in examples:
            path = os.path.join(EXAMPLES, example, name)
            if parts[example] or os.path.exists(path):
                write_text(path, tokenize(dump(name, parts[example])))
    print(f"captured {ZED_CONFIG} into core/ and examples/")


def main():
    if len(sys.argv) < 2 or sys.argv[1] not in ("install", "capture"):
        sys.exit(__doc__)
    if sys.argv[1] == "install":
        install(sys.argv[2:])
    else:
        capture()


if __name__ == "__main__":
    main()
