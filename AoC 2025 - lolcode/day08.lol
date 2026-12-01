HAI 1.3
CAN HAS STDIO?
CAN HAS STRING?

OBTW
Input today is a set of 3D coordinates, representing junction boxes 
which are to be connected using strings of fairy lights. The junction
boxes which are the closest distance are connected first. Any which
are already connected through other junction boxes ("transitivity"
in mathematical terms) are ignored.
TLDR

BTW Setup ----------------------------------------------------------------
I HAS A inputName ITZ "NOMNOMZ/8"
I HAS A calculateDistanceLookup ITZ FAIL    BTW Switch between calculating or reading cached values
I HAS A sortDistanceLookup ITZ FAIL 		BTW Switch between sorting or reading cached values
I HAS A bigNumber ITZ 9999999999999

I HAS A target ITZ A NUMBR
I HAS A FILENAME ITZ A YARN
I HAS A maxDistance ITZ A NUMBR
I HAS A minDistance ITZ A NUMBR
inputName, WTF?
	OMG "NOMNOMZ/8"
		target R 1000
		FILENAME R "STASH/d08_dist_NOMNOMZ"
		minDistance R 769505
		maxDistance R 25172216750
		GTFO
	OMG "TREATZ/8"
		target R 10
		FILENAME R "STASH/d08_dist_TREATZ"
		minDistance R 100427
		maxDistance R 1990571
		GTFO
	OMGWTF
		VISIBLE "U HAZ RONG FILE, SILLY"
OIC
VISIBLE target
I HAS A sortedFilename ITZ SMOOSH FILENAME AN "_sorted" MKAY

BTW Open file ------------------------------------------------------------
BTW Need this for the KOORDINATEZ object as well as populating the distanceLookup
HOW IZ I READ_FILE YR filename
	VISIBLE "Attempting to read file..."
	I HAS A readFile ITZ I IZ STDIO'Z OPEN YR filename AN YR "r" MKAY
	I IZ STDIO'Z DIAF YR readFile MKAY
	O RLY?
		YA RLY, VISIBLE "Failed to open file for reading"
		NO WAI, VISIBLE "Successfully opened the file for reading"
	OIC

	BTW Assign the whole contents of the file to a YARN
	I HAS A yarn ITZ I IZ STDIO'Z LUK YR readFile AN YR 9999999999 MKAY
	I IZ STDIO'Z CLOSE YR readFile MKAY
	VISIBLE "File size (chars):: " AN I IZ STRING'Z LEN YR yarn MKAY
	FOUND YR yarn
IF U SAY SO

I HAS A contents ITZ I IZ READ_FILE YR inputName MKAY

BTW Parsing inputs ------------------------------------------------------------

HOW IZ I charIsNumeric YR char
	char, WTF?
		OMG "1"
		OMG "2"
		OMG "3"
		OMG "4"
		OMG "5"
		OMG "6"
		OMG "7"
		OMG "8"
		OMG "9"
		OMG "0"
			FOUND YR WIN
		OMGWTF
			FOUND YR FAIL
	OIC
IF U SAY SO

HOW IZ I isNumbr YR yarn

	BTW Checks if a YARN can be cast into a NUMBR
	IM IN YR yarnLoop UPPIN YR yarnIdx TIL BOTH SAEM yarnIdx AN I IZ STRING'Z LEN YR yarn MKAY
		I HAS A char ITZ I IZ STRING'Z AT YR yarn AN YR yarnIdx MKAY
		BOTH SAEM FAIL AN I IZ charIsNumeric YR char MKAY, O RLY?
			YA RLY, FOUND YR FAIL
		OIC
	IM OUTTA YR yarnLoop
	FOUND YR WIN
IF U SAY SO

HOW IZ I READIN YR yarn AN YR delimiter AN YR limit
	BTW VISIBLE "delimiter:: " AN delimiter
	BTW Separate a YARN into a numerically indexed BUKKIT of YARNs using a delimiter
	I HAS A yarnSize ITZ I IZ STRING'Z LEN YR yarn MKAY
	DIFFRINT delimiter AN I IZ STRING'Z AT YR yarn AN YR DIFF OF yarnSize AN 1 MKAY
	O RLY?
		YA RLY
			yarn R SMOOSH yarn AN delimiter MKAY
			yarnSize R SUM OF yarnSize AN 1
	OIC
	I HAS A output ITZ A BUKKIT
	output HAS A LEN ITZ 0
	I HAS A buffer ITZ ""
	I HAS A count ITZ 0
	IM IN YR readLoop UPPIN YR idx TIL BOTH SAEM idx AN SMALLR OF yarnSize AN limit
	BTW VISIBLE "readloop idx:: " AN idx
		I HAS A char ITZ I IZ STRING'Z AT YR yarn AN YR idx MKAY
		BOTH SAEM char AN delimiter, O RLY?
			YA RLY
				BTW new item
				I IZ isNumbr YR buffer MKAY, O RLY?
					YA RLY, buffer IS NOW A NUMBR
				OIC
				output HAS A SRS output'Z LEN ITZ buffer
				buffer R ""
				output'Z LEN R SUM OF output'Z LEN AN 1
				count R SUM OF count AN 1
			NO WAI
				buffer R SMOOSH buffer AN char MKAY
		OIC
	IM OUTTA YR readLoop
	FOUND YR output
IF U SAY SO

HOW IZ I READIN_CSV YR yarn AN YR limit
	BTW Creates a BUKKIT of BUKKITz, everything's indexed numerically from 0
	I HAS A array ITZ I IZ READIN YR yarn AN YR ":)" AN YR limit MKAY
	I HAS A csvOutput ITZ A BUKKIT
	csvOutput HAS A LEN ITZ array'Z LEN
	csvOutput HAS A SIZE ITZ array'Z LEN
	IM IN YR arrayLoop UPPIN YR arrayIdx TIL BOTH SAEM arrayIdx AN array'Z LEN
		BTW VISIBLE ",:: " AN arrayIdx 
		I HAS A arrayYarn ITZ array'Z SRS arrayIdx
		I HAS A newBukkit ITZ I IZ READIN YR arrayYarn AN YR "," AN YR bigNumber MKAY
		csvOutput HAS A SRS arrayIdx ITZ newBukkit
	IM OUTTA YR arrayLoop
	FOUND YR csvOutput
IF U SAY SO

VISIBLE "Parsing input..."
OBTW
	So KOORDINATEZ is structured as follows:
	It is a integer-indexed dictionary, so the keys are 0...n 
	where n+1 is the number of coordinates in the input data.
	So KOORDINATEZ'Z SRS 0 gives a BUKKIT containing the first set of coordinates.
	The coordinates inside the BUKKIT are also stored numerically. 
	So say for some input of coordinates (x,y,z):
		I HAS A coords0 ITZ KOORDINATEZ'Z SRS 0:
		coords0'Z 0 = x
		coords0'Z 1 = y
		coords0'Z 2 = z

TLDR
VISIBLE "Storing KOORDINATEZ"
I HAS A KOORDINATEZ ITZ I IZ READIN_CSV YR contents AN YR bigNumber MKAY
VISIBLE "... finished storing"
BTW Add things for circuits
KOORDINATEZ HAS A CIRCUIT_MAX ITZ 0

VISIBLE "... finished parsing."

BTW Calculating the distance between each pair of junction boxes - this takes several hours ---------------------------------------------------------------------
VISIBLE "Computing..."

BTW Add circuit as a value to KOORDINATEZ
IM IN YR circuitzLoop UPPIN YR idx TIL BOTH SAEM idx AN KOORDINATEZ'Z LEN
	I HAS A koords ITZ KOORDINATEZ'Z SRS idx
	koords HAS A circuit ITZ 0
IM OUTTA YR circuitzLoop

HOW IZ I GET_CIRCUIT YR idx
	I HAS A coords ITZ KOORDINATEZ'Z SRS idx
	FOUND YR coords'Z circuit
IF U SAY SO

HOW IZ I MEASURIN YR coordinates1 AN YR coordinates2
	BTW Produces a distance between two sets of coordinates (which are BUKKITs).
	BTW I am *not* writing a function to square-root but x^2+y^2+z^2 will do the job.
	I HAS A koords1 ITZ KOORDINATEZ'Z SRS coordinates1
	I HAS A koords2 ITZ KOORDINATEZ'Z SRS coordinates2
	I HAS A x_dist ITZ DIFF OF koords1'Z SRS 0 AN koords2'Z SRS 0
	I HAS A y_dist ITZ DIFF OF koords1'Z SRS 1 AN koords2'Z SRS 1
	I HAS A z_dist ITZ DIFF OF koords1'Z SRS 2 AN koords2'Z SRS 2
	I HAS A x_dist_squared ITZ PRODUKT OF x_dist AN x_dist
	I HAS A y_dist_squared ITZ PRODUKT OF y_dist AN y_dist
	I HAS A z_dist_squared ITZ PRODUKT OF z_dist AN z_dist
	FOUND YR SUM OF SUM OF x_dist_squared AN y_dist_squared AN z_dist_squared
IF U SAY SO


O HAI IM distanceLookup
	I HAS A SIZE ITZ 0
	OBTW 
	Elements will look sort of like this:
	idx: (coords1_idx, coords2_idx, distance)
	TLDR
KTHX

HOW IZ I KOMBININ YR circuit1 AN YR circuit2
	BTW Every box which is in circuit1 will be assigned to circuit2
	IM IN YR circuitLoop UPPIN YR idx TIL BOTH SAEM idx AN KOORDINATEZ'Z SIZE
		I HAS A coords ITZ KOORDINATEZ'Z SRS idx
		BOTH SAEM coords'Z circuit AN circuit1, O RLY?
			YA RLY
				coords'Z circuit R circuit2
		OIC
	IM OUTTA YR circuitLoop
IF U SAY SO

HOW IZ I KONNECTIN YR idx AN YR lookup
	BTW "connects" two junction boxes 
	I HAS A NTUPLE ITZ lookup'Z SRS idx
	
	I HAS A COORDS1 ITZ NTUPLE'Z SRS 0				BTW index of coordinates
	I HAS A koords1 ITZ KOORDINATEZ'Z SRS COORDS1   BTW bukkit containing (x,y,z) as (0,1,2) and circuit
	I HAS A COORDS1_CIRCUIT ITZ koords1'Z circuit	BTW circuit

	I HAS A COORDS2 ITZ NTUPLE'Z SRS 1				BTW index of coordinates
	I HAS A koords2 ITZ KOORDINATEZ'Z SRS COORDS2   BTW bukkit containing (x,y,z) as (0,1,2) and circuit
	I HAS A COORDS2_CIRCUIT ITZ koords2'Z circuit	BTW circuit
	BOTH OF BOTH SAEM 0 AN COORDS1_CIRCUIT AN BOTH SAEM 0 AN COORDS2_CIRCUIT, O RLY?
		YA RLY
			BTW Case 1: Both in no circuits (ID=0). Create a new circuit and add them.
			KOORDINATEZ'Z CIRCUIT_MAX R SUM OF KOORDINATEZ'Z CIRCUIT_MAX AN 1
			koords1'Z circuit R KOORDINATEZ'Z CIRCUIT_MAX
			koords2'Z circuit R KOORDINATEZ'Z CIRCUIT_MAX
			BTW VISIBLE "New circuit #" AN KOORDINATEZ'Z CIRCUIT_MAX
			FOUND YR WIN
		MEBBE BOTH SAEM 0 AN COORDS1_CIRCUIT
			BTW Case 2a: One is in a circuit and the other isn't. Add the other to the circuit.
			koords1'Z circuit R COORDS2_CIRCUIT
			BTW VISIBLE "Puttin " AN COORDS1 AN " into circuit " COORDS2_CIRCUIT
			FOUND YR WIN
		MEBBE BOTH SAEM 0 AN COORDS2_CIRCUIT
			BTW Case 2b: One is in a circuit and the other isn't. Add the other to the circuit.
			koords2'Z circuit R COORDS1_CIRCUIT
			BTW VISIBLE "Puttin " AN COORDS2 AN " into circuit " COORDS1_CIRCUIT
			FOUND YR WIN
		NO WAI
			BTW Case 3: Both in different circuits. Combine the two circuits.
			I IZ KOMBININ YR COORDS1_CIRCUIT AN YR COORDS2_CIRCUIT MKAY
			BTW VISIBLE "Smooshin circuit " AN COORDS1_CIRCUIT AN " an circuit " AN COORDS2_CIRCUIT AN " into circuit " AN COORDS2_CIRCUIT
			FOUND YR WIN
	OIC
	FOUND YR FAIL
IF U SAY SO

HOW IZ I COMPARE_CIRCUITZ YR idx AN YR lookup
BTW Returns a tuple of the circuits that the two junction boxes are connected to
	I HAS A NTUPLE ITZ lookup'Z SRS idx

	I HAS A koords1_idx ITZ NTUPLE'Z SRS 0
	I HAS A koords1 ITZ KOORDINATEZ'Z SRS koords1_idx
	I HAS A koords2_idx ITZ NTUPLE'Z SRS 1
	I HAS A koords2 ITZ KOORDINATEZ'Z SRS koords2_idx

	I HAS A TWOPLE ITZ A BUKKIT
	TWOPLE HAS A SRS 0 ITZ koords1'Z circuit
	TWOPLE HAS A SRS 1 ITZ koords2'Z circuit

	FOUND YR TWOPLE
IF U SAY SO

HOW IZ I SAEM_CIRCUITZ YR idx AN YR lookup
	BTW returns WIN if the junction boxes are already in the same circuit
	I HAS A TUPLE ITZ I IZ COMPARE_CIRCUITZ YR idx AN YR distanceLookup MKAY
	BOTH SAEM 0 AN SMALLR OF TUPLE'Z SRS 0 AN TUPLE'Z SRS 1, O RLY?
		BTW One of these isn't in a circuit
		YA RLY, FOUND YR FAIL
	OIC
	FOUND YR BOTH SAEM TUPLE'Z SRS 0 AN TUPLE'Z SRS 1
IF U SAY SO


OBTW
Step 1: Populate distance lookup

This takes like 2 hours or something to complete, so I'm going to write it to a cache and then read it from the cache
TLDR

VISIBLE "Creating distance lookup table..."
BTW Lower(?) triangular search will produce a lookup distance between any two sets of coordinates

BOTH OF calculateDistanceLookup AN sortDistanceLookup, O RLY?
	YA RLY
		BTW try to open file **here**, before you do half a million distance calculations
		I HAS A writeFile ITZ I IZ STDIO'Z OPEN YR FILENAME AN YR "w" MKAY
		I HAS A exception ITZ A NOOB   BTW Seems as good a way as any to create an exception...
		I IZ STDIO'Z DIAF YR writeFile MKAY, O RLY?
			YA RLY, VISIBLE "Failed to open file for writing", VISIBLE exception
			NO WAI, VISIBLE "Successfully opened " AN FILENAME AN " for writing"
		OIC

		BTW Now do half a million distance calculations
		IM IN YR coordsLoop1 UPPIN YR idx1 TIL BOTH SAEM idx1 AN KOORDINATEZ'Z LEN
		OBTW
			BOTH SAEM 100 AN BIGGR OF 100 AN idx1, O RLY?
				YA RLY, VISIBLE "distLookup:: " AN idx1
				MEBBE BOTH SAEM 0 AN MOD OF idx1 AN 10
					VISIBLE "distLookup:: " AN idx1
			OIC
		TLDR

			IM IN YR coordsLoop2 UPPIN YR idx2 TIL BOTH SAEM idx2 AN BIGGR OF idx1 AN idx2

				BTW create a 3tuple of indices for the two sets of coordinates, and the distance between them
				I HAS A distanceNTuple ITZ A BUKKIT

				distanceNTuple HAS A SRS 0 ITZ idx1
				I IZ STDIO'Z SCRIBBEL YR writeFile AN YR distanceNTuple'Z coords1 MKAY
				I IZ STDIO'Z SCRIBBEL YR writeFile AN YR "," MKAY

				distanceNTuple HAS A SRS 1 ITZ idx2
				I IZ STDIO'Z SCRIBBEL YR writeFile AN YR distanceNTuple'Z coords2 MKAY
				I IZ STDIO'Z SCRIBBEL YR writeFile AN YR "," MKAY

				BTW calculate distance between coordinates and record the result
				distanceNTuple HAS A SRS 2 ITZ I IZ MEASURIN YR idx1 AN YR idx2 MKAY
				I IZ STDIO'Z SCRIBBEL YR writeFile AN YR distanceNTuple'Z SRS 2 MKAY
				I IZ STDIO'Z SCRIBBEL YR writeFile AN YR ":)" MKAY

				BTW Add the 3tuple to the lookup
				distanceLookup HAS A SRS distanceLookup'Z SIZE ITZ distanceNTuple
				distanceLookup'Z SIZE R SUM OF distanceLookup'Z SIZE AN 1
				BTW Write out
			IM OUTTA YR coordsLoop2
		IM OUTTA YR coordsLoop1

		I IZ STDIO'Z CLOSE YR writeFile MKAY
	MEBBE sortDistanceLookup
		BTW Read cached values instead
		VISIBLE "Reading unsorted distance lookup"
		I HAS A unsortedDistYarn ITZ I IZ READ_FILE YR FILENAME MKAY
		distanceLookup R I IZ READIN_CSV YR unsortedDistYarn AN YR bigNumber MKAY
OIC

VISIBLE "... table complete."



OBTW
Step 2: Sort
TLDR

BTW Sorting algorithm stuff --------------------------------------------------------------

distanceLookup HAS A NAME ITZ "sorted"
distanceLookup HAS A MAX ITZ maxDistance BTW Cheating a bit here by looking at the cached file.
distanceLookup HAS A MIN ITZ minDistance BTW Cheating a bit here by looking at the cached file.

HOW IZ I PUTTIN YR b AN YR item AN YR numbr
	BTW adding a new element to a bukkit
	b HAS A SRS b'Z SIZE ITZ item
	b'Z MAX R BIGGR OF b'Z MAX AN numbr
	b'Z MIN R SMALLR OF b'Z MIN AN numbr
	b'Z SIZE R SUM OF b'Z SIZE AN 1
IF U SAY SO

HOW IZ I REASSIGNIN YR b AN YR item
	BTW Putting things back into a bukkit
	BTW we should be putting the same number of things back into the bukkit
	b'Z SRS b'Z SIZE R item
	b'Z SIZE R SUM OF b'Z SIZE AN 1
IF U SAY SO

HOW IZ I REMOVIN YR b AN YR idx
	b'Z SRS idx R NOOB
	b'Z SIZE R DIFF OF b'Z SIZE AN 1
IF U SAY SO



HOW IZ I ALL_SAEM YR b
	BTW For a BUKKIT Of NUMBRz (or YARNZ, I suppose) returns WIN if all values are the same
	I HAS A item_0 ITZ b'Z SRS 0
	IM IN YR elementLoop UPPIN YR idx TIL BOTH SAEM idx AN b'Z SIZE
		I HAS A item ITZ b'Z SRS idx
		DIFFRINT item_0'Z SRS 2 AN item'Z SRS 2, O RLY?
			YA RLY, FOUND YR FAIL
		OIC
	IM OUTTA YR elementLoop
	FOUND YR WIN
IF U SAY SO


HOW IZ I GETTIN_NEW_BUKKIT YR name
	OBTW
	Creates an empty bukkit with fresh values for SIZE, MAX, and NAME
	TLDR
	I HAS A new_bukkit ITZ A BUKKIT
	new_bukkit HAS A SIZE ITZ 0
	new_bukkit HAS A MAX ITZ 0 BTW <--- max value for each element
	new_bukkit HAS A MIN ITZ 99999999999 BTW <--- min value for each element
	new_bukkit HAS A NAME ITZ name
	FOUND YR new_bukkit
IF U SAY SO

HOW IZ I GET_BUKKIT_INTERVALS YR b
OBTW
	0. Bukkitz need to split the interval between MAX and MIN
	1. Want at most 10 bukkitz
	2. If fewer than 10 items, want that number of bukkitz
TLDR
	I HAS A intervalSize ITZ SUM OF 1 AN DIFF OF outerBukkit'Z MAX AN outerBukkit'Z MIN
	I HAS A numbrOfBukkitz ITZ SMALLR OF intervalSize AN SMALLR OF outerBukkit'Z SIZE AN 10
	I HAS A bukkitSize ITZ QUOSHUNT OF intervalSize AN DIFF OF numbrOfBukkitz AN 1
IF U SAY SO

HOW IZ I CREATE_SET_OF_EMPTY_BUKKITZ YR outerBukkit
	OBTW
		0. Bukkitz need to split the interval between MAX and MIN
		1. Want at most 10 bukkitz
		2. If fewer than 10 items, want that number of bukkitz
	TLDR
	BTW Name recursively, so you'll get sorted_0 to sorted_9, then sorted_0_0 to sorted_0_9 to sorted_9_0 to sorted_9_9, etc
	I HAS A intervalSize ITZ SUM OF 1 AN DIFF OF outerBukkit'Z MAX AN outerBukkit'Z MIN
	I HAS A numbrOfBukkitz ITZ SMALLR OF intervalSize AN SMALLR OF outerBukkit'Z SIZE AN 10
	I HAS A bukkitSize ITZ QUOSHUNT OF intervalSize AN numbrOfBukkitz 
	IM IN YR createBukkitzLoop UPPIN YR newBukkitIdx TIL BOTH SAEM newBukkitIdx AN numbrOfBukkitz
		I HAS A bukkitName ITZ SMOOSH outerBukkit'Z NAME AN "_" AN newBukkitIdx MKAY
		I HAS A newBukkit ITZ I IZ GETTIN_NEW_BUKKIT YR bukkitName MKAY
		outerBukkit HAS A SRS bukkitName ITZ newBukkit
	IM OUTTA YR createBukkitzLoop
IF U SAY SO

HOW IZ I SORT_INTO_BUKKITZ YR outerBukkit
	I HAS A intervalSize ITZ SUM OF 1 AN DIFF OF outerBukkit'Z MAX AN outerBukkit'Z MIN
	I HAS A numbrOfBukkitz ITZ SMALLR OF intervalSize AN SMALLR OF outerBukkit'Z SIZE AN 10
	I HAS A bukkitSize ITZ QUOSHUNT OF intervalSize AN numbrOfBukkitz 
	BTW Start sorting things into BUKKITZ
	I HAS A infiniteLoopException ITZ A NOOB
	I HAS A loopMax ITZ outerBukkit'Z SIZE
	BTW loop through each element in the outer bukkit and assign to the inner bukkitz
	IM IN YR elementLoop UPPIN YR elementIdx TIL BOTH SAEM elementIdx AN loopMax
		I HAS A tuple ITZ outerBukkit'Z SRS elementIdx
		I HAS A valueToBeSorted ITZ tuple'Z SRS 2
		I HAS A assigned ITZ FAIL
		IM IN YR bukkitLoop UPPIN YR bukkitIdx TIL BOTH SAEM assigned AN WIN
			BOTH SAEM bukkitIdx AN numbrOfBukkitz, O RLY?
				YA RLY, VISIBLE "Infinite looooop", VISIBLE infiniteLoopException
			OIC

			I HAS A bukkitMaxValue ITZ SUM OF outerBukkit'Z MIN AN PRODUKT OF bukkitSize AN SUM OF bukkitIdx AN 1
			DIFFRINT valueToBeSorted AN BIGGR OF valueToBeSorted AN bukkitMaxValue, O RLY?
				YA RLY
					I HAS A bukkitName ITZ SMOOSH outerBukkit'Z NAME AN "_" AN bukkitIdx MKAY
					I HAS A bukkit ITZ outerBukkit'Z SRS bukkitName
					I IZ PUTTIN YR bukkit AN YR tuple AN YR valueToBeSorted MKAY
					assigned R WIN
				MEBBE BOTH SAEM bukkitIdx AN DIFF OF numbrOfBukkitz AN 1
					BTW Last bukkit - don't worry about max value
					I HAS A bukkitName ITZ SMOOSH outerBukkit'Z NAME AN "_" AN bukkitIdx MKAY
					I HAS A bukkit ITZ outerBukkit'Z SRS bukkitName
					I IZ PUTTIN YR bukkit AN YR tuple AN YR valueToBeSorted MKAY
					assigned R WIN
			OIC
		IM OUTTA YR bukkitLoop
	IM OUTTA YR elementLoop
IF U SAY SO

HOW IZ I SORTIN YR bukkitOfNumbrz
	I IZ CREATE_SET_OF_EMPTY_BUKKITZ YR bukkitOfNumbrz MKAY

	I IZ SORT_INTO_BUKKITZ YR bukkitOfNumbrz MKAY

	I HAS A intervalSize ITZ SUM OF 1 AN DIFF OF bukkitOfNumbrz'Z MAX AN bukkitOfNumbrz'Z MIN
	I HAS A numbrOfBukkitz ITZ SMALLR OF intervalSize AN SMALLR OF bukkitOfNumbrz'Z SIZE AN 10
	I HAS A bukkitSize ITZ QUOSHUNT OF intervalSize AN numbrOfBukkitz 
	I HAS A loopMax ITZ bukkitOfNumbrz'Z SIZE
	IM IN YR elementLoop UPPIN YR elementIdx TIL BOTH SAEM elementIdx AN loopMax
		BTW Closest we can get to manual garbage collection is deallocation
		I IZ REMOVIN YR bukkitOfNumbrz AN YR elementIdx MKAY
	IM OUTTA YR elementLoop

	IM IN YR bukkitSizeLoop UPPIN YR bukkitIdx TIL BOTH SAEM bukkitIdx AN numbrOfBukkitz
		I HAS A bukkitName ITZ SMOOSH bukkitOfNumbrz'Z NAME AN "_" AN bukkitIdx MKAY
		I HAS A bukkit ITZ bukkitOfNumbrz'Z SRS bukkitName

		BTW Recursion - sort the new buckets in the same way until they contain at most one element
		DIFFRINT 1 AN BIGGR OF bukkit'Z SIZE AN 1, O RLY?
			YA RLY 
				I IZ ALL_SAEM YR bukkit MKAY, O RLY?
					YA RLY
					NO WAI, I IZ SORTIN YR bukkit MKAY
				OIC
		OIC
		BTW Finally, re-assign all the values in order. Use recursion because it's easier.
		IM IN YR elementLoop UPPIN YR elementIdx TIL BOTH SAEM elementIdx AN bukkit'Z SIZE
			I IZ REASSIGNIN YR bukkitOfNumbrz AN YR bukkit'Z SRS elementIdx MKAY
		IM OUTTA YR elementLoop
		I HAS A max ITZ bukkit'Z SIZE
		IM IN YR elementLoop UPPIN YR elementIdx TIL BOTH SAEM elementIdx AN max
			I IZ REMOVIN YR bukkit AN YR elementIdx MKAY
		IM OUTTA YR elementLoop
	IM OUTTA YR bukkitSizeLoop
IF U SAY SO

BTW Sort the distanceLookup table and write out the sorted values, or read in the sorted values
sortDistanceLookup, O RLY?
	YA RLY
		VISIBLE "Sorting the lookup table"
		I IZ SORTIN YR distanceLookup MKAY
		VISIBLE "... sorted."

		I HAS A writeFile ITZ I IZ STDIO'Z OPEN YR sortedFilename AN YR "w" MKAY
		I IZ STDIO'Z DIAF YR writeFile MKAY, O RLY?
			YA RLY, VISIBLE "Failed to open file for writing"
			NO WAI, VISIBLE "Successfully opened file for writing"
		OIC
		IM IN YR elementLoop UPPIN YR idx TIL BOTH SAEM idx AN distanceLookup'Z SIZE
			I HAS A distanceNTuple ITZ distanceLookup'Z SRS idx
			I IZ STDIO'Z SCRIBBEL YR writeFile AN YR distanceNTuple'Z SRS 0  MKAY
			I IZ STDIO'Z SCRIBBEL YR writeFile AN YR "," MKAY
			I IZ STDIO'Z SCRIBBEL YR writeFile AN YR distanceNTuple'Z SRS 1  MKAY
			I IZ STDIO'Z SCRIBBEL YR writeFile AN YR ":)" MKAY
			BTW now we've sorted, don't need to keep the distances. That'll save a bit of memory.
		IM OUTTA YR elementLoop
		I IZ STDIO'Z CLOSE YR writeFile MKAY
	NO WAI
		VISIBLE "Reading sorted distance lookup"
		I HAS A sortedYarn ITZ I IZ READ_FILE YR sortedFilename MKAY
		distanceLookup R I IZ READIN_CSV YR sortedYarn AN YR 1001 MKAY 

OIC

BTW -------------------------------------------------------------

OBTW
Step 3: Connect junction boxes
TLDR

I HAS A connectionCount ITZ 0

VISIBLE "Pairing up the junction boxes..."
BTW IM IN YR distanceLookupLoop UPPIN YR idx TIL BOTH SAEM connectionCount AN DIFF OF target AN 1
IM IN YR distanceLookupLoop UPPIN YR idx TIL BOTH SAEM idx AN target
	BTW VISIBLE "Loop number:: " AN idx
	OBTW Print progress to console
	BOTH SAEM 100 AN BIGGR OF 100 AN connectionCount, O RLY?
		YA RLY, VISIBLE "connections:: " AN connectionCount
		MEBBE BOTH SAEM 0 AN MOD OF connectionCount AN 10
			VISIBLE "connections:: " AN connectionCount
	OIC
	TLDR
	I HAS A row ITZ distanceLookup'Z SRS idx
	I HAS A circuit1 ITZ I IZ GET_CIRCUIT YR row'Z SRS 0 MKAY
	I HAS A circuit2 ITZ I IZ GET_CIRCUIT YR row'Z SRS 1 MKAY
	BTW VISIBLE ":)Lookin at " AN row'Z SRS 0 AN "(" AN circuit1 AN ")" AN " AN " AN row'Z SRS 1 AN "(" AN circuit2 AN ")" 
	I IZ SAEM_CIRCUITZ YR idx AN YR distanceLookup MKAY, O RLY?
		YA RLY BTW In same circuit - don't connect
			BTW VISIBLE row'Z SRS 0 AN " an " AN row'Z SRS 1 AN " r in the same circuit lol"
		NO WAI
			BTW Not in same circuit - connect
			I IZ KONNECTIN YR idx AN YR distanceLookup MKAY
			I HAS A lookup_item ITZ distanceLookup'Z SRS idx
			I HAS A coords1 ITZ KOORDINATEZ'Z SRS lookup_item'Z SRS 0
			I HAS A coords2 ITZ KOORDINATEZ'Z SRS lookup_item'Z SRS 1
			BTW Check for success, and increase connectionCount
			O RLY?
				YA RLY, connectionCount R SUM OF connectionCount AN 1
				NO WAI, VISIBLE "oh no"
			OIC

	OIC

IM OUTTA YR distanceLookupLoop

VISIBLE "... we're out of fairy lights!"

OBTW
Count the number of junction boxes in each circuit
i.e. the number of times each 'circuit' value appears in KOORDINATEZ
TLDR

I HAS A count ITZ A BUKKIT
IM IN YR countLoop UPPIN YR idx TIL BOTH SAEM idx AN SUM OF KOORDINATEZ'Z CIRCUIT_MAX AN 1
	count HAS A SRS idx ITZ 0
IM OUTTA YR countLoop

IM IN YR coordsLoop UPPIN YR idx TIL BOTH SAEM idx AN KOORDINATEZ'Z SIZE
	BTW Find out which circuit the KOORDINATEZ item is in, and increase that count by 1
	I HAS A item ITZ KOORDINATEZ'Z SRS idx
	I HAS A circuit_id ITZ item'Z circuit
	count'Z SRS circuit_id R SUM OF count'Z SRS circuit_id AN 1
IM OUTTA YR coordsLoop


VISIBLE "Counts:: "
IM IN YR countLoop UPPIN YR idx TIL BOTH SAEM idx AN SUM OF KOORDINATEZ'Z CIRCUIT_MAX AN 1
	BOTH SAEM count'Z SRS idx AN 0, O RLY?
		YA RLY
		NO WAI
			VISIBLE idx AN ":: " AN count'Z SRS idx
	OIC
IM OUTTA YR countLoop
VISIBLE "end counts"

I HAS A largestCircuitSize ITZ 0
I HAS A secondLargestCircuitSize ITZ 0
I HAS A thirdLargestCircuitSize ITZ 0

IM IN YR countLoop UPPIN YR idx TIL BOTH SAEM idx AN SUM OF KOORDINATEZ'Z CIRCUIT_MAX AN 1
DIFFRINT idx AN 0, O RLY?
	YA RLY, DIFFRINT count'Z SRS idx AN 0, O RLY?
		YA RLY, DIFFRINT largestCircuitSize AN BIGGR OF largestCircuitSize AN count'Z SRS idx, O RLY?
			YA RLY
				thirdLargestCircuitSize R secondLargestCircuitSize
				secondLargestCircuitSize R largestCircuitSize
				largestCircuitSize R count'Z SRS idx
			MEBBE DIFFRINT secondLargestCircuitSize AN BIGGR OF secondLargestCircuitSize AN count'Z SRS idx
				thirdLargestCircuitSize R secondLargestCircuitSize
				secondLargestCircuitSize R largestCircuitSize
			MEBBE DIFFRINT thirdLargestCircuitSize AN BIGGR OF thirdLargestCircuitSize AN count'Z SRS idx
				thirdLargestCircuitSize R count'Z SRS idx
		OIC
	OIC
OIC
IM OUTTA YR countLoop

VISIBLE "... finished computing."
VISIBLE largestCircuitSize
VISIBLE secondLargestCircuitSize
VISIBLE thirdLargestCircuitSize

VISIBLE "Answer:: " AN PRODUKT OF PRODUKT OF largestCircuitSize AN secondLargestCircuitSize AN thirdLargestCircuitSize

VISIBLE "Finished."

KTHXBYE