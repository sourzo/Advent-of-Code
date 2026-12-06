"""
Part 1
----
Find the 3 most common IDs and multiply their values

"""
from collections import Counter
from math import prod

from helpers import integer_list

input = integer_list(
    day_number=1, 
    test=False, 
    )

def part1():
    frequencies = Counter(input)
    most_common = frequencies.most_common(3)
    print(prod([x[0] for x in most_common]))

def part2():
    frequencies = Counter(input)
    least_common = frequencies.most_common()[-1::-1]
    print(prod([x[0] for x in least_common[:3]]))


if __name__ == "__main__":
    print("Solution 1:")
    part1()
    print("\nSolution 2:")
    part2()
