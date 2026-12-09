
from helpers import str_list


class PasswordGenerator:
    seed: str
    start: int
    length: int
    steps: int = 0
    string: str

    def __init__(self, is_test: bool) -> None:
        input = str_list(
            day_number=8, 
            test=is_test, 
        )
        input_values = [x.split(":")[1].strip() for x in input]
        self.seed = input_values[0]
        self.start = int(input_values[1])
        self.length = int(input_values[2])
        self.string = self.seed

    def step(self):
        self.steps += 1
        substr = self.string[self.steps-1 : 2*self.steps-1]
        substr_rev = substr[::-1]
        self.string = self.string + substr_rev


    def check_for_password(self):
        return len(self.string) >= self.start + self.length

    def get_password(self):
        return self.string[self.start-1:self.start-1+self.length]


def part1(is_test: bool):
    generator = PasswordGenerator(is_test)
    while generator.check_for_password() is False:
        generator.step()
    print(generator.get_password())

def part2(is_test: bool):
    generator = PasswordGenerator(is_test)
    generator.start += 100_000_000_000_000
    #TODO recursion? calculate?

if __name__ == "__main__":
    print("Solution 1:")
    part1(False)
    print("\nSolution 2:")
    part2(True)

