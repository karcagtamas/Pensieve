using Pensieve.Mobile.Views.Auth;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Pensieve.Mobile.ViewModels;

public class LoginViewModel : INotifyPropertyChanged
{
    private INavigation navigation;
    private string userName;
    private string password;

    public event PropertyChangedEventHandler PropertyChanged;

    public Command RegisterBtn { get; }
    public Command LoginBtn { get; }

    public string UserName
    {
        get => userName;
        set
        {
            userName = value;
            RaisePropertyChanged("UserName");
        }
    }

    public string Password
    {
        get => password;
        set
        {
            password = value;
            RaisePropertyChanged("Password");
        }
    }

    public LoginViewModel(INavigation navigation)
    {
        this.navigation = navigation;
        RegisterBtn = new Command(RegisterBtnTappedAsync);
        LoginBtn = new Command(LoginBtnTappedAsync);
    }

    private async void LoginBtnTappedAsync(object obj)
    {
        /*var authProvider = new FirebaseAuthProvider(new FirebaseConfig(webApiKey));
        try
        {
            var auth = await authProvider.SignInWithEmailAndPasswordAsync(UserName, UserPassword);
            var content = await auth.GetFreshAuthAsync();
            var serializedContent = JsonConvert.SerializeObject(content);
            Preferences.Set("FreshFirebaseToken", serializedContent);
            await this._navigation.PushAsync(new Dashboard());
        }
        catch (Exception ex)
        {
            await App.Current.MainPage.DisplayAlert("Alert", ex.Message, "OK");
            throw;
        }

        */
    }

    private async void RegisterBtnTappedAsync(object obj)
    {
        await navigation.PushAsync(new RegisterPage());
    }

    private void RaisePropertyChanged(string v)
    {
        PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(v));
    }

}
