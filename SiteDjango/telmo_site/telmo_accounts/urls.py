app_name = 'telmo_accounts'

from django.urls import path
from . import views

urlpatterns = [
    path('', views.account_list, name='list'),
    path('buy/', views.SipAccountCreateView.as_view(), name='buy'),
    path('<int:pk>/', views.account_detail, name='detail'),
    path('<int:pk>/add_credit/', views.add_credit, name='add_credit'),
]
