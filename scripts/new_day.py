#!/usr/bin/env python3
"""Create src/AoC/Y<year>/Day<dd>.hs from a template with examples you enter.

Usage: scripts/new_day.py

If the file already exists it is left alone and the template is printed instead.
"""
import sys
from pathlib import Path

SRC = Path(__file__).resolve().parent.parent / "src" / "AoC"


def ask_int(prompt):
    while True:
        answer = input(prompt).strip()
        if answer.isdigit() and int(answer) > 0:
            return int(answer)
        print("Please enter a positive number.")


def ask_example(n):
    print(f"Example {n}: paste the input, then a line with only '.' to finish.")
    lines = []
    while (line := input()) != ".":
        lines.append(line)
    return "\n".join(lines), input(f"Answer for example {n}: ").strip()


def haskell_string(s):
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\t", "\\t")
    return f'"{escaped}"'


def template(year, day, examples):
    entries = "\n            , ".join(f"({haskell_string(i)}, {haskell_string(a)})" for i, a in examples)
    return f"""module AoC.Y{year}.Day{day:02d} where


import AoC.Solution


solution :: Solution
solution = Solution {{
    part1 = Part {{
        solve = solve1,
        examples = [
              {entries}
        ]
    }},
    part2 = Nothing
}}

solve1 :: String -> String
solve1 = undefined
"""


def main():
    year = ask_int("Year: ")
    day = ask_int("Day: ")
    examples = [ask_example(1)]
    while input("Add another example? [y/N] ").strip().lower() in ("y", "yes"):
        examples.append(ask_example(len(examples) + 1))

    path = SRC / f"Y{year}" / f"Day{day:02d}.hs"
    code = template(year, day, examples)
    if path.exists():
        print(f"warning: {path} already exists, not overwriting. Template:\n", file=sys.stderr)
        print(code, end="")
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(code)
    print(f"Created {path}")


if __name__ == "__main__":
    try:
        main()
    except (EOFError, KeyboardInterrupt):
        sys.exit("\naborted, nothing written")
