
def str_list(
        day_number: int, 
        test: bool = False, 
        ) -> list[str]:
    if test:
        FOLDER = "examples/"
    else:
        FOLDER = "inputs/"

    DAY_STR = str(day_number).zfill(2)

    with open(FOLDER + DAY_STR + ".txt") as indata:
        return [line.strip() for line in indata]

def integer_list(
        day_number: int, 
        test: bool = False, 
) -> list[int]:
    return [int(s) for s in str_list(
        day_number=day_number,
        test=test,
    )]
        
