using Pensieve.Mobile.ViewModels;

namespace Pensieve.Mobile.Views.Auth;

public partial class LoginPage : ContentPage
{
	public LoginPage()
	{
		InitializeComponent();
		BindingContext = new LoginViewModel(Navigation);
	}
}