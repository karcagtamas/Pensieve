namespace Pensieve.Logic.Models.Auth;

public class TokenModel
{
    public string RefreshToken { get; set; } = default!;
    public string ClientId { get; set; } = default!;
}
