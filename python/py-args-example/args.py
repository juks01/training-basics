"""
	Simple python script to print given arguments.
"""



# Import sys library. This is used for argv.
import sys



# Check if arguments given. First one is this script's name.
if len(sys.argv) > 1: # If arguments is given.
	print("Arguments:", end=" ")

	for arg in sys.argv[1:]: # Loop thru arguments
		print(arg, end=" ")

else: # If no arguments is given
	print("Try giving some arguments.", end=" ")



print() # Print extra linefeed.
