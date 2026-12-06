from collections import Counter

from helpers import str_list

colours = {
    "r": 0,
    "o": 1,
    "y": 2,
    "g": 3,
    "b": 4,
    "v": 5,
}

def distance(a: str, b: str):
    a_numeric = colours[a]
    b_numeric = colours[b]

    if b_numeric > a_numeric:
        return b_numeric - a_numeric
    else:
        return 6 - a_numeric + b_numeric

class Robot:
    instructions: str
    current_waypoint: str = "r"
    distance_travelled: int = 0

    def __init__(self, test: bool = False) -> None:
        self.instructions = str(str_list(
            day_number=2, 
            test=test,
            )[0])

    def move(self, to: str):
        self.distance_travelled += distance(self.current_waypoint, to)
        self.current_waypoint = to

def part1():
    robot = Robot()
    for x in robot.instructions:
        robot.move(to=x)
    print(robot.distance_travelled)

def part2():
    robot = Robot()
    freq = Counter(robot.instructions)
    new_instructions = "r"*freq["r"] + "v"*freq["v"] + "b"*freq["b"] + "g"*freq["g"] + "y"*freq["y"] + "o"*freq["o"]
    robot.instructions = new_instructions
    for x in robot.instructions:
        robot.move(to=x)
    print(robot.distance_travelled)
    # I mean you could just calculate it but where's the fun in that

if __name__ == "__main__":
    print("Solution 1:")
    part1()
    print("\nSolution 2:")
    part2()
