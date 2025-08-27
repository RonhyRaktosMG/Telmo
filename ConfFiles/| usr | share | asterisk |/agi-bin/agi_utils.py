import sys


def agi_verbose(msg, level=3):
    sys.stdout.write(f'VERBOSE "{msg}" {level}\n')
    sys.stdout.flush()