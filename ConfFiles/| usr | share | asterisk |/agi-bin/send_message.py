#!/usr/bin/env python3
import sys
from asterisk.ami import AMIClient, SimpleAction
from agi_utils import agi_verbose



def send_message(destination, message_body):


    # Paramètres
    to_sip = f'sip:{destination}'
    from_sip = 'admin'
    body = message_body

    # Envoi du message via AMI
    client = AMIClient(address='127.0.0.1', port=5038)
    client.login(username='telmo', secret='telmo')

    action = SimpleAction(
        'MessageSend',
        **{
            'To': to_sip,
            'From': from_sip,
            'Body': body
        }
    )
    client.send_action(action)
    client.logoff()

    agi_verbose(f"Envoie du message à {to_sip}")



if __name__ == "__main__":
    # Récupère l’appelant passé par le Dialplan
    _caller = sys.argv[1]
    _message_body = sys.argv[2]
    send_message(_caller, _message_body)