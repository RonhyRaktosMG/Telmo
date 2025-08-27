# telmo_site/urls.py
from django.contrib import admin
from django.urls import include, path

urlpatterns = [
    path('admin/', admin.site.urls),
    path('telmo_accounts/', include('telmo_accounts.urls', namespace='telmo_accounts')),
    path('', include('django.contrib.auth.urls')),  # login/logout views
]
