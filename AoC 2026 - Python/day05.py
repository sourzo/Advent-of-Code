import itertools as it
from math import floor

from helpers import str_list

"""
Day 5
-----

Pushing buttons on a special microwave

The microwave buttons all do different things to the number on the display.

Part 1: Sum of all values attainable by pushing 3 buttons

Part 2: Sum of all values attainable by pushing any number of buttons, 
given that the display only has 4 digits, so pushing a button which would
give more than 4 digits does nothing.

"""


def apply_button(display: int, b: str,):
    if b.startswith("*"):
        display *= int(b[1:])
    elif b.startswith("/"):
        display = floor(display / int(b[1:]))
    elif b == "oct":
        display = int(oct(display)[2:])
    elif b == "bksp":
        display = floor(display / 10)
    elif b.isdigit():
        display = 10*display + int(b)
    else:
        digits = b.split("->")
        display_str = str(display)
        display_str = display_str.replace(digits[0], digits[1])
        display = int(display_str)
    return display


def part1(is_test: bool):
    input = str_list(
        day_number=5, 
        test=is_test, 
    )[0].split()

    buttons = {x.strip("[]") for x in input}
    # The only buttons which can turn a zero into a nonzero:
    changes_zero = {x for x in buttons if x.isdigit() or x.startswith("0")}

    button_permutations = it.product(buttons, repeat=3)
    output = set()

    for permutation in button_permutations:
        if not set(permutation).intersection(changes_zero):
            continue #noop
        display = 0
        for button in permutation:
            if display == 0 and button not in changes_zero:
                continue #noop
            display = apply_button(display, button)
        if display != 0:
            output.add(display)

    print(output)
    print(sum(output))


def part2(is_test: bool):
    input = str_list(
        day_number=5, 
        test=is_test, 
    )[0].split()

    buttons = {x.strip("[]") for x in input}

    # 1) If the number gets too big (more than 4 digits) then stop
    # 2) If you reach a number that's already been reached, then are you really doing anything?
    # 3) All permutations of length 1, then length 2, etc... 
    new_numbers_added = True
    number_of_pushes = 0
    display_values = {0}
    while new_numbers_added:
        number_of_pushes += 1
        new_numbers_added = False

        new_values = set()
        for start in display_values:
            for button in buttons:
                new_value = apply_button(start, button)
                if new_value < 10000 and new_value not in display_values:
                    new_values.add(new_value)
                    new_numbers_added = True
        if new_numbers_added:
            display_values.update(new_values)
    print(sum(display_values))

if __name__ == "__main__":
    print("Solution 1:")
    part1(False)
    print("\nSolution 2:")
    part2(False)
