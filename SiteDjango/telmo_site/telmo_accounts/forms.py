from django import forms
from .models import SipAccount

class SipAccountForm(forms.ModelForm):
    class Meta:
        model = SipAccount
        fields = '__all__'
        widgets = {
            'name': forms.TextInput(attrs={'class': 'telmo-input'}),
            'secret': forms.PasswordInput(attrs={'class': 'telmo-input'}),
            'callerid': forms.TextInput(attrs={'class': 'telmo-input'}),
            'context': forms.TextInput(attrs={'class': 'telmo-input'}),
            'host': forms.TextInput(attrs={'class': 'telmo-input'}),
            'credit': forms.NumberInput(attrs={'class': 'telmo-input'}),
            'type': forms.TextInput(attrs={'class': 'telmo-input'}),
            'disallow': forms.TextInput(attrs={'class': 'telmo-input'}),
            'allow': forms.TextInput(attrs={'class': 'telmo-input'}),
            'callbackextension': forms.TextInput(attrs={'class': 'telmo-input'}),
            'ipaddr': forms.TextInput(attrs={'class': 'telmo-input'}),
            'port': forms.TextInput(attrs={'class': 'telmo-input'}),
            'regseconds': forms.NumberInput(attrs={'class': 'telmo-input'}),
            'nat': forms.TextInput(attrs={'class': 'telmo-input'}),
            'qualify': forms.TextInput(attrs={'class': 'telmo-input'}),
        }

        def clean_name(self):
            name = self.cleaned_data.get('name')
            if SipAccount.objects.filter(name=name).exists():
                raise forms.ValidationError("Ce nom de compte existe déjà.")
            return name

class AddCreditForm(forms.Form):
    amount = forms.DecimalField(max_digits=10, decimal_places=2, min_value=0.01)
