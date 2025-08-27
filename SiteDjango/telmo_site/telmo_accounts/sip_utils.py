from asterisk.ami import AMIClient, SimpleAction

def send_sip_message(account, message_text):
    client = AMIClient(address='127.0.0.1', port=5038)
    client.login(username='telmo', secret='telmo')

    action = SimpleAction(
        'MessageSend',
        **{
            'To': f'sip:{account.name}',
            'From': 'Admin',
            'Body': message_text
        }
    )
    client.send_action(action)
    client.logoff()
