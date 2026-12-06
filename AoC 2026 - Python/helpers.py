
def read_as_list(
        day_number: int, 
        test: bool = False, 
        parse_numbers: bool = False,
        ):
    if test:
        FOLDER = "examples/"
    else:
        FOLDER = "inputs/"

    DAY_STR = str(day_number).zfill(2)

    with open(FOLDER + DAY_STR + ".txt") as indata:
        if parse_numbers:
            return [int(line.strip()) for line in indata]
        else:
            return [line.strip() for line in indata]

def integer_list(
        day_number: int, 
        test: bool = False, 
):
    return read_as_list(
        day_number=day_number,
        test=test,
        parse_numbers=True
    )
        
def str_list(
        day_number: int, 
        test: bool = False, 
):
    return read_as_list(
        day_number=day_number,
        test=test,
        parse_numbers=False
    )
        
if __name__ == "__main__":
    print(read_as_list(1,True))