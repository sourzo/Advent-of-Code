from typing import NamedTuple

from helpers import str_list


class Coordinate(NamedTuple):
    row: int
    col: int


class Map:
    rows: list
    number_of_rows: int
    width: int
    count_squares: int = 0

    def __init__(self, is_test: bool) -> None:
        self.rows = str_list(
            day_number=3, 
            test=is_test, 
            )

        self.number_of_rows = len(self.rows)
        self.width = len(self.rows[0])

    def is_corner(self, coord: Coordinate):
        return self.rows[coord.row][coord.col] == "#"


    def is_square(self, left: Coordinate, right: Coordinate):
        if left.row != right.row:
            raise ValueError("Check using points on the same row")

        if not self.is_corner(left) or not self.is_corner(right):
            return False
        
        length = right.col - left.col

        bottom_row = left.row + length
        if bottom_row > self.number_of_rows - 1:
            return False

        bottom_left = Coordinate(row=bottom_row, col=left.col)
        bottom_right = Coordinate(row=bottom_row, col=right.col)

        return all([self.is_corner(bottom_left), self.is_corner(bottom_right)])

    def check_row_for_squares(self, row_num):
        for x in range(self.width-1):
            for y in range(x+1, self.width):
                x_coord = Coordinate(row=row_num, col=x)
                y_coord = Coordinate(row=row_num, col=y)
                if self.is_square(left=x_coord, right=y_coord):
                    self.count_squares += 1

    def check_all_for_squares(self):
        for row in range(self.number_of_rows):
            self.check_row_for_squares(row)


def part1(is_test: bool):
    input = Map(is_test)
    input.check_all_for_squares()
    print(input.count_squares)

def part2():
    #TODO Day 3 part 2
    pass

if __name__ == "__main__":
    print("Solution 1:")
    part1(False)
    print("\nSolution 2:")
    part2()
