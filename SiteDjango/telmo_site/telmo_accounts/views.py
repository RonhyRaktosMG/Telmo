from django.contrib import messages
from django.shortcuts import render, get_object_or_404, redirect
from django.urls import reverse_lazy
from django.views.generic import CreateView

from .models import SipAccount
from .forms import SipAccountForm, AddCreditForm
from .sip_utils import send_sip_message


def account_list(request):
    accounts = SipAccount.objects.all()
    q = request.GET.get("q", "")

    if q:
        accounts = accounts.filter(name__icontains=q)  # recherche insensible à la casse

    return render(request, 'telmo_accounts/account_list.html', {'accounts': accounts})

def account_detail(request, pk):
    account = get_object_or_404(SipAccount, pk=pk)
    return render(request, 'telmo_accounts/account_detail.html', {'account': account})

def add_credit(request, pk):
    account = get_object_or_404(SipAccount, pk=pk)
    if request.method == 'POST':
        form = AddCreditForm(request.POST)
        if form.is_valid():
            account.credit += form.cleaned_data['amount']
            account.save()

            print("Andefa mesage")
            send_sip_message(account, f"Votre crédit a été rechargé de {form.cleaned_data['amount']} Ar : Nouveau {account.credit} Ar")
            messages.success(request, "Crédit ajouté et message SIP envoyé !")

            return redirect('telmo_accounts:detail', pk=account.pk)
    else:
        form = AddCreditForm()
    return render(request, 'telmo_accounts/add_credit.html', {'form': form, 'account': account})


class SipAccountCreateView(CreateView):
    model = SipAccount
    form_class = SipAccountForm
    template_name = 'telmo_accounts/account_create.html'
    success_url = reverse_lazy('telmo_accounts:list')

    def form_valid(self, form):
        # Définir callerid automatiquement
        account = form.save(commit=False)
        account.callerid = f'"User {account.name}" <{account.name}>'
        account.save()
        return super().form_valid(form)

    def form_invalid(self, form):
        # Ici form.errors contient déjà toutes les erreurs
        return super().form_invalid(form)