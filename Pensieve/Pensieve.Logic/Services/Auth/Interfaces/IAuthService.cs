using Pensieve.Logic.DTOs.Auth;
using Pensieve.Logic.Models.Auth;

namespace Pensieve.Logic.Services.Auth.Interfaces;

public interface IAuthService
{
    Task<TokenDTO> Login(LoginModel model);
    Task Register(RegistrationModel model);
    void Logout(string clientId);
}
