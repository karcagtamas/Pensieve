using Pensieve.Mobile.ViewModels;

namespace Pensieve.Mobile.Views.Auth;

public partial class RegisterPage : ContentPage
{
	public RegisterPage()
	{
        InitializeComponent();
        BindingContext = new RegisterViewModel(Navigation);
    }
}