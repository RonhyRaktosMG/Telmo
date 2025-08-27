#!/usr/bin/env python3
import sys
import pyodbc

caller = sys.argv[1]
called = sys.argv[2]

DSN = "asterisk-telmo"  # Nom du DSN dans res_odbc.conf
PRIX_PAR_SECONDE = 1

credit = 0
credit_ok = False

def agi_verbose(msg, level=3):
    sys.stdout.write(f'VERBOSE "{msg}" {level}\n')
    sys.stdout.flush()

try:
    conn = pyodbc.connect(f'DSN={DSN}')
    cursor = conn.cursor()
    cursor.execute("SELECT credit FROM telmo_accounts_sipaccount WHERE name=?", caller)
    row = cursor.fetchone()
    if row:
        credit = int(row[0])
        credit_ok = credit > 0
    conn.close()
except Exception as e:
    agi_verbose(f"Erreur DB: {e}")

agi_verbose(f"Credit: {credit} ||| CreditOk: {credit_ok}")

print(f"SET VARIABLE CREDITOK {'1' if credit_ok else '0'}")
print(f"SET VARIABLE CREDIT {credit}")
print(f"SET VARIABLE MAXTIME {credit * 1000}")
sys.stdout.flush()

