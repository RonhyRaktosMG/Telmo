#!/usr/bin/env python3

import feedparser
import pyodbc
from send_message import send_message
import sys



def get_news():
    # URL du feed Atom
    url = "https://www.lexpress.mg/feeds/posts/default"

    # Parse le flux
    feed = feedparser.parse(url)

    # Parcours des entrées et affichage des titres
    s = []
    for entry in feed.entries:
        # print(entry.title)
        s.append(entry.title)
    
    
    #print(s)
    return s

def get_and_send_news(caller):
    s=get_news()
    send_message(caller, "=========== Voici les actualités à Mada =========")
    for act in s:
        send_message(caller, act)
    send_message(caller, "=========== =========================== =========")


if __name__ == "__main__":
    _caller = sys.argv[1]
    get_and_send_news(_caller)

