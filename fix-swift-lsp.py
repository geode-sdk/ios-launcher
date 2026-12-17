# personal script just for me to fix swift lsp from not working on theos+linux
# the main problem was that the json theos generates is sort of incorrect for swift (it assumes -dump-version exists and such)
# basically, run the `make commands` command, then this python file to fix lsp

import json
import os
import sys
from pathlib import Path

THEOS = Path(
    os.environ.get(
        "THEOS",
        os.path.expanduser("~/.theos"),
    )
).expanduser().resolve()

compile_commands = Path("compile_commands.json").resolve()

if not compile_commands.is_file():
    print("couldnt find relevant files")
    sys.exit()

try:
    with compile_commands.open("r") as f:
        entries = json.load(f)
except json.JSONDecodeError as e:
    print(f"invalid json: {e}", file.sys.stderr)
    sys.exit()

if not isinstance(entries, list):
    sys.exit()

preserved_entries = [
    entry
    for entry in entries
    if not Path(entry["file"]).suffix.lower() == ".swift"
]

swift_files = {}
for entry in entries:
    if not Path(entry["file"]).suffix.lower() == ".swift":
        continue
    path = Path(entry["file"])
    if path.is_absolute:
        path = path.resolve()
    else:
        path = (Path(entry["directory"]) / path).resolve()

    swift_files[str(path)] = path

swift_files = sorted(swift_files.values())

if swift_files:
    # reference
    # [
    #   {
    #     "directory": "/tmp/testing/testproject-lsp",
    #     "command": "/home/fire/.theos/toolchain/linux/iphone/bin/swiftc -sdk /home/fire/.theos/sdks/iPhoneOS16.5.sdk -resource-dir /home/fire/.theos/toolchain/linux/iphone/bin/../lib/swift -target arm64-apple-ios14.0 -swift-version 5 -typecheck ContentView.swift",
    #     "file": "ContentView.swift"
    #   }
    # ]
    command = [
        str(THEOS / "toolchain" / "linux" / "iphone" / "bin" / "swiftc"),
        "-sdk",
        str(THEOS / "sdks" / "iPhoneOS16.5.sdk"),
        "-resource-dir",
        str(THEOS / "toolchain" / "linux" / "iphone" / "lib" / "swift"),
        "-target arm64-apple-ios14.0 -swift-version 5 -typecheck",
    ]
    command.extend(str(path) for path in swift_files)
    command = " ".join(command)

    for swift_file in swift_files:
        preserved_entries.append(
            {
                "directory": str(compile_commands.parent),
                "command": command,
                "file": str(swift_file)
            }
        )

print(preserved_entries)

tmp_file = compile_commands.with_suffix(".tmp")

with tmp_file.open("w") as f:
    json.dump(
        preserved_entries,
        f,
        ensure_ascii=False
    )
    f.write("\n")

tmp_file.replace(compile_commands)

print(f"Wrote to {compile_commands}")
print(f"Preserved non-Swift entries: {len(preserved_entries) - len(swift_files)}")
print(f"Generated Swift entries: {len(swift_files)}")

if swift_files:
    print("Swift files:")
    for path in swift_files:
        print(path)
else:
    print("No Swift files found")
