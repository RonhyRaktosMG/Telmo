# Asterisk Credit-Based Telephony System

This project implements a VoIP telephony system using **Asterisk** with credit-based call management. It also includes a **Django web interface** to manage user accounts and their credit.

## Features

- Outgoing calls with credit/time verification
- Automatic call recording
- Call duration limits based on user credit
- Credit transfer between users
- Checking credit balance via special dial codes
- Access to Madagascar news via a special extension
- Automatic credit update after calls
- Web interface to manage accounts and credit

## Asterisk Dialplan Highlights

- **Outgoing calls:** `0X.`  
  - Checks user credit before allowing the call  
  - Records the call in `/var/spool/asterisk/recordings/`  
  - Limits call duration based on available credit  

- **Credit inquiry:** `*123#`  
  - Sends SIP message with the remaining credit  

- **Credit transfer:** `*321*<dest>*<amount>`  
  - Transfers credit from the caller to another user  

- **News update:** `*111#`  
  - Provides the latest news from Madagascar  

- **Credit update:** executed on call hangup (`h` priority)  

## Python AGIs

- `check_credit.py` – Verifies the user's available credit  
- `update_credit.py` – Updates user credit after call  
- `send_message.py` – Sends SIP messages to users  
- `transfer_credit.py` – Handles credit transfers  
- `get_mada_news.py` – Retrieves news for the user  

## Web Interface

A **Django** web interface is included to:

- Manage user accounts
- View and update user credit
- Monitor call records

## Installation

1. Install **Asterisk** and Python dependencies.  
2. Copy configuration files in ConfFiles.  
3. Place Python AGI scripts in `/usr/share/asterisk/agi-bin/`.  
4. Set proper permissions for scripts and recordings directory.  
5. Run Django web server to manage users.

## Usage

- Dial `0X.` for outgoing calls (X = any number)  
- Dial `*123#` to check your credit  
- Dial `*321*<dest>*<amount>` to transfer credit  
- Dial `*111#` to get news updates  



Ronhy Raktos - 2025

