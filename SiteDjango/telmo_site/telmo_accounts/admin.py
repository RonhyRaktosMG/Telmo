# accounts/admin.py
from django.contrib import admin
from .models import SipAccount

@admin.register(SipAccount)
class SipAccountAdmin(admin.ModelAdmin):
    list_display = ('id','name','credit','ipaddr','host','context')
    search_fields = ('name','callerid','ipaddr')
    readonly_fields = ()  # si managed=False, il vaut mieux éviter modifications massives

