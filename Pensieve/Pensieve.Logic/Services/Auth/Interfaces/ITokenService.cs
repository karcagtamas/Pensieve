using Pensieve.DataAccess.Entities;
using Pensieve.Logic.DTOs.Auth;

namespace Pensieve.Logic.Services.Auth.Interfaces;

public interface ITokenService
{
    string BuildAccessToken(UserTokenDTO user, IList<string> roles);
    RefreshToken BuildRefreshToken(string clientId);
    Task<TokenDTO> Refresh(string refreshToken, string clientId);
}
