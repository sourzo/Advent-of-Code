"""
Day 6
-----
A grid of lights and their connections

Part 1: Find the ID of the centre light in the grid

Part 2: Assigning a coordinate system to the grid, 
 find the coordinates of the light with ID 2026

"""
from helpers import str_list


def parse_input(is_test: bool):
    input = str_list(
        day_number=6, 
        test=is_test, 
    )
    # Create a dict of each light and its neighbours. 
    sep1 = [tuple(x.split("-")) for x in input]
    sep2 = {int(x): {int(z) for z in y.split(",")} for x, y in sep1}
    # Sneaky input: There's lights which aren't listed as a key in the dict, but are listed as neighbours
    missing_lights = set()
    for connection_set in sep2.values():
        for light in connection_set:
            if light not in sep2:
                missing_lights.add(light)
    [sep2.setdefault(light, set()) for light in missing_lights]

    # The input only gives some of its neighbours, so we need to fill in the rest:
    for light1, neighbours1 in sep2.items():
        if len(neighbours1) < 4:
            for light2, some_neighbours2 in sep2.items():
                if light2 != light1 and light1 in some_neighbours2:
                    neighbours1.add(light2)
                    if len(neighbours1) == 4:
                        break
    return sep2

class Lights:
    corners: set
    sides: set
    internal: set
    connections: dict[int, set]

    def __init__(self, connections: dict):
        self.connections = connections
        self.categorise()

    def categorise(self):
        self.corners = {x for x, y in self.connections.items() if len(y) == 2}
        self.sides = {x for x, y in self.connections.items() if len(y) == 3}
        self.internal = {x for x, y in self.connections.items() if len(y) == 4}

    def remove_outer_layer(self):
        """Remove the lights at the sides and corners. Update the connections."""
        if len(self.internal) == 1:
            return
        outer_layer = self.corners.union(self.sides)
        for light in outer_layer:
            for connection in self.connections[light]:
                if connection in self.connections:
                    self.connections[connection].discard(light)
            self.connections.pop(light)
        self.categorise()

def part1(is_test: bool):
    input = parse_input(is_test)
    lights = Lights(input) 
    while len(lights.internal) > 1:
        lights.remove_outer_layer()
    print(lights.internal.pop())

def part2(is_test: bool):
    pass
    #TODO

if __name__ == "__main__":
    print("Solution 1:")
    part1(False)
    print("\nSolution 2:")
    part2(True)
