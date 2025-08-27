#!/usr/bin/env python3
import sys
import pyodbc
from send_message import send_message



def transfer_credit(source_account, dest_account, amount):
    DSN = "asterisk-telmo"

    def agi_verbose(msg, level=3):
        sys.stdout.write(f'VERBOSE "{msg}" {level}\n')
        sys.stdout.flush()

    if not source_account or not dest_account or amount <= 0:
        agi_verbose(f"Paramètres invalides : source={source_account}, dest={dest_account}, amount={amount}")
        send_message(source_account, "Code de transfert incorrecte : *321*numero_destinataire*montant#")
        sys.exit(1)

    try:
        conn = pyodbc.connect(f'DSN={DSN}')
        cursor = conn.cursor()

        # Récupérer le crédit actuel de l'expéditeur
        cursor.execute("SELECT credit FROM telmo_accounts_sipaccount WHERE name=?", source_account)
        row_source = cursor.fetchone()

        if not row_source:
            agi_verbose(f"Compte source {source_account} introuvable")
            send_message(source_account, f"Il semble que essayer d'envoyer du credit depuis une compte source {source_account} introuvable, veuillez réessayer")
            conn.close()
            sys.exit(1)

        solde_source = float(row_source[0])

        if solde_source < amount:
            agi_verbose(f"Crédit insuffisant pour {source_account} ({solde_source} < {amount})")
            send_message(source_account, f"Crédit insuffisant pour {source_account} ({solde_source} < {amount})")
            conn.close()
            sys.exit(1)

        # Récupérer le crédit actuel du destinataire
        cursor.execute("SELECT credit FROM telmo_accounts_sipaccount WHERE name=?", dest_account)
        row_dest = cursor.fetchone()
        if not row_dest:
            agi_verbose(f"Compte destinataire {dest_account} introuvable")
            send_message(source_account, f"Il semble que essayer d'envoyer du credit depuis une compte destinataire {dest_account} introuvable, veuillez réessayer")
            conn.close()
            sys.exit(1)

        solde_dest = float(row_dest[0])

        # Mettre à jour les soldes
        nouveau_solde_source = solde_source - amount
        nouveau_solde_dest = solde_dest + amount

        cursor.execute("UPDATE telmo_accounts_sipaccount SET credit=? WHERE name=?", nouveau_solde_source, source_account)
        cursor.execute("UPDATE telmo_accounts_sipaccount SET credit=? WHERE name=?", nouveau_solde_dest, dest_account)
        conn.commit()

        agi_verbose(f"Transfert OK: {amount} Ar de {source_account} -> {dest_account}")
        agi_verbose(f"Nouveaux soldes: {source_account}={nouveau_solde_source}, {dest_account}={nouveau_solde_dest}")
        send_message(source_account, f"Transfert OK: {amount} Ar de {source_account} vers {dest_account}. Votre nouveau solde est: {nouveau_solde_source} Ar.")
        send_message(dest_account, f"Transfert OK: {amount} Ar de {source_account} vers {dest_account}. Votre nouveau solde est: {nouveau_solde_dest} Ar.")

        conn.close()
    except Exception as e:
        agi_verbose(f"Erreur DB: {e}")


if __name__ == "__main__":
    # Arguments AGI
    _source_account = sys.argv[1] if len(sys.argv) > 1 else None  # l'appelant
    _dest_account = sys.argv[2] if len(sys.argv) > 2 else None
    _amount = int(sys.argv[3]) if len(sys.argv) > 3 else 0

    transfer_credit(_source_account, _dest_account, _amount)