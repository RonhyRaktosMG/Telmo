from django.db import models

class SipAccount(models.Model):
    name = models.CharField(max_length=50, unique=True)
    secret = models.CharField(max_length=50)
    callerid = models.CharField(max_length=50, blank=True, null=True)
    context = models.CharField(max_length=50, default='internal', blank=True)
    host = models.CharField(max_length=15, default='dynamic', blank=True)
    credit = models.DecimalField(max_digits=10, decimal_places=2, default=0.00)
    type = models.CharField(max_length=10, default='friend')
    disallow = models.CharField(max_length=200, default='all')
    allow = models.CharField(max_length=200, default='ulaw')
    callbackextension = models.CharField(max_length=40, blank=True)
    ipaddr = models.CharField(max_length=45, blank=True, null=True)
    port = models.CharField(max_length=5, blank=True, null=True)
    regseconds = models.IntegerField(default=0)
    nat = models.CharField(max_length=3, default='no')
    qualify = models.CharField(max_length=10, default='yes')

    def __str__(self):
        return self.name
