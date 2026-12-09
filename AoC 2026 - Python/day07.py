"""
Day 7: A lesson in business continuity
An emergency shovel should be clearly signposted for all elves to see.
What if the elf with the instructions had called in sick today? 
What if I wasn't there to interpret the convoluted location instructions?
Christmas would be cancelled, that's what.
As it is, we've lost hours of dig time while I figure out where the shovel is,
and that's going to translate into overtime.

Part 1: Find the emergency shovel 

"""

import re
from dataclasses import dataclass

from helpers import str_list


@dataclass
class Coordinates:
    x: int
    y: int

    def inverse(self):
        return Coordinates(-1*self.x, -1*self.y)

    def __add__(self, coords_2):
        return Coordinates(
            self.x + coords_2.x,
            self.y + coords_2.y
        )

    def __str__(self):
        return f"{self.x},{self.y}"


class ShovelLocator:
    unknown_locations: set
    known_locations: dict[str, Coordinates]
    relative_locations: dict[str, dict[str, Coordinates]]
    between_locations: dict[str, tuple]
    original_data: list[str]

    def __init__(self, is_test: bool) -> None:
        self.original_data = str_list(
            day_number=7, 
            test=is_test, 
        )
        self.known_locations = {}
        self.relative_locations = {}
        self.between_locations = {}

        for s in self.original_data:
            if "at" in s:
                # known_locations
                split = s.split(" is at ")
                loc_coords = [int(x) for x in split[1].split(",")]
                self.known_locations[split[0]] = Coordinates(loc_coords[0], loc_coords[1])
            elif "from" in s:
                # relative_locations
                split = re.split(" is | from ", s)
                split[1] = [int(x) for x in split[1].split(",")]
                self.upsert_relative_location(
                    origin=split[2],
                    destination=split[0],
                    vector=Coordinates(
                        split[1][0],
                        split[1][1]
                    )
                )
            else:
                # between_locations
                split = re.split(" is between | and ", s)
                self.between_locations[split[0]] = split[1], split[2]
        # Work out the names of all unknown locations
        self.unknown_locations = {x for x in self.relative_locations if x not in self.known_locations}
        unknown_between_keys = {x for x in self.between_locations if x not in self.known_locations}
        unknown_between_values = {loc for x in self.between_locations for loc in self.between_locations[x] if loc not in self.known_locations}
        self.unknown_locations.update(unknown_between_keys)
        self.unknown_locations.update(unknown_between_values)


    def upsert_relative_location(self, destination: str, origin: str, vector: Coordinates):
        """
        Y is -2,+8 from X:

        - destination = Y
        - origin = X
        - vector = Coordinates(-2,8)

        self.relative_locations[Y][X] = Coordinates(-2,8)
        
        But also conversely: 

        X is +2,-8 from Y:
        self.relative_locations[X][Y] = Coordinates(2,-8)
        """
        self.relative_locations.setdefault(destination, {})
        self.relative_locations[destination][origin] = vector
        self.relative_locations.setdefault(origin, {})
        self.relative_locations[origin][destination] = vector.inverse()


    def resolve_between(self, name: str) -> bool:
        """If the named location is in `between_locations` and it's not a known location,
        then calculate & record its location and then remove it from the `between_locations` dict.

        Returns True if it manages to locate the location, False otherwise
        """
        if name in self.between_locations:
            locations = self.between_locations[name]
            if set(locations).issubset(self.known_locations):
                # Calculate the location halfway between the two points.
                loc_0_x = self.known_locations[locations[0]].x
                loc_0_y = self.known_locations[locations[0]].y
                loc_1_x = self.known_locations[locations[1]].x
                loc_1_y = self.known_locations[locations[1]].y
                new_x = int((loc_0_x + loc_1_x)/2)
                new_y = int((loc_0_y + loc_1_y)/2)
                if new_x < 0 or new_y < 0:
                    raise RuntimeError("Shouldn't get negative numbers in coordinates")
                new_coords = Coordinates(new_x, new_y)

                # Remove from the between list
                self.between_locations.pop(name)

                # Assign a new location to known locations
                self.add_location(name, new_coords)
                return True
        return False


    def resolve_relative(self, name: str) -> bool:
        """If the named location is in the `relative_locations` dict and it's not a known location, 
        then calculate & record its location.
        
        Returns True if it manages to locate the location, False otherwise

        """
        if name in self.relative_locations and name not in self.known_locations:
            destination = name
            # Find any origin which is a known location
            try:
                origin = next(x for x in self.relative_locations[name] if x in self.known_locations)
            except StopIteration:
                # Didn't find any known locations - exit
                return False
            origin_location: Coordinates = self.known_locations[origin]
            # How to get from origin to destination:
            vector: Coordinates = self.relative_locations[destination][origin]
            destination_location = origin_location + vector
            # Add to known locations
            self.add_location(name, destination_location)
            return True
        return False
        

    def add_location(self, name: str, coordinates: Coordinates):
        self.known_locations[name] = coordinates
        self.resolve_between(name)
        self.unknown_locations.remove(name)
        

def part1(is_test: bool):
    locator = ShovelLocator(is_test)
    while "SHOVEL" not in locator.known_locations:
        for x in locator.unknown_locations:
            if locator.resolve_relative(x):
                break
            if locator.resolve_between(x):
                break
    print(locator.known_locations["SHOVEL"])


def part2(is_test: bool):
    locator = ShovelLocator(is_test)
    made_progress = True
    iteration_count = 0
    while "X" not in locator.known_locations and made_progress:
        made_progress = False
        if iteration_count%10 == 0:
            print(f"iteration:{iteration_count}")
        for x in locator.unknown_locations:
            if locator.resolve_relative(x):
                made_progress = True
                iteration_count += 1
                break
            if locator.resolve_between(x):
                made_progress = True
                iteration_count += 1
                break
    if "X" in locator.known_locations:
        print(locator.known_locations["X"])
    else:
        print("Maybe you need to use transitive inferences")



if __name__ == "__main__":
    print("Solution 1:")
    part1(False)
    print("\nSolution 2:")
    part2(False)

