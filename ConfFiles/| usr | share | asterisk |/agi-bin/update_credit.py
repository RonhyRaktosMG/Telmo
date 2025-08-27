#!/usr/bin/env python3
import sys
import pyodbc
from agi_utils import agi_verbose
from send_message import send_message



def update_credit(caller, billsec):


    DSN = "asterisk-telmo"
    PRIX_PAR_SECONDE = 1



    try:
        conn = pyodbc.connect(f'DSN={DSN}')
        cursor = conn.cursor()
        
        # Récupérer le crédit actuel
        cursor.execute("SELECT credit FROM telmo_accounts_sipaccount WHERE name=?", caller)
        row = cursor.fetchone()
        if row:
            solde = int(row[0])
            cout = billsec * PRIX_PAR_SECONDE
            nouveau_solde = max(0, solde - cout)

            cursor.execute("UPDATE telmo_accounts_sipaccount SET credit=? WHERE name=?", nouveau_solde, caller)
            conn.commit()
            agi_verbose(f"Facturation OK: {billsec}s -> nouveau solde {nouveau_solde} pour {caller}")
            send_message(caller, f"Appel terminé, durée:{billsec}s. Votre nouveau solde est {nouveau_solde}.")
        else:
            agi_verbose(f"Compte {caller} introuvable en DB")

        conn.close()
    except Exception as e:
        agi_verbose(f"Erreur DB: {e}")

if __name__ == "__main__":
    _caller = sys.argv[1]
    _billsec = int(sys.argv[2])

    update_credit(_caller, _billsec)