"""
Day 4
-----
Find the length of the shortest repeating pattern possible ("smallest number of instructions")
 in a string ("barcode"), where missing letters are represented by question-marks.
"""

import re

from helpers import str_list

input = str_list(
            day_number=4, 
            test=False, 
            )

def separate(s: str) -> list[str]:
    """Separates an input string into a list of alternating strings of letters and question-marks"""
    if s:
        if s.startswith("?") or s.endswith("?"):
            raise ValueError("String is assumed to start and end with a letter")
        s_char = [x for x in re.split(r"\?+", s) if x]
        s_qmark = [x for x in re.split(r"[a-z]+", s) if x]
        result = []
        for i in range(len(s_qmark)):
            result.extend([s_char[i], s_qmark[i]])
        result.append(s_char[-1])
        return result
    return []

def distinct(s: str) -> set[str]:
    """Returns the set of distinct letters in the string"""
    return set(s.replace("?",""))

def count_distinct(s: str):
    return len(distinct(s))

def simplify_case(s: str):
    """Shortcuts to simplify the solution"""
    # Remove question-marks from start and end of each string, 
    # because they aren't needed to solve it
    s = s.strip("?")

    # If there's only one letter present, then it simplifies to a string of letters
    # e.g. "???d???dd?" can be solved as "dddddddddd"
    if count_distinct(s) == 1:
        s = ""

    return s

def lower_bound(s: str):
    """Returns a lower bound for the number of instructions required"""
    # It's got to be at least as big as the number of letters
    return count_distinct(s)

def repeat_length(s):
    """Counts the length of the shortest repeat in the string"""
    for n in range(lower_bound(s), len(s)):
        if is_repeat_of_length(s, n):
            return n
    return len(s)

def is_repeat_of_length(s: str, length: int):
    """Checks if the string is made up of a repeating substring of the given length"""
    for start in range(length):
        subsequence = set(s[start::length]).difference({"?"})
        if len(subsequence) > 1:
            return False
    return True

def part1():
    total_number_of_instructions = 0

    for s in input:
        simplified = simplify_case(s)
        if simplified:
            total_number_of_instructions += repeat_length(simplified)
        else:
            total_number_of_instructions += 1

    print(total_number_of_instructions)

def part2():
    barcode = "".join(input)
    barcode = simplify_case(barcode)
    print(repeat_length(barcode))


if __name__ == "__main__":
    print("Solution 1:")
    part1()
    print("\nSolution 2:")
    part2()
