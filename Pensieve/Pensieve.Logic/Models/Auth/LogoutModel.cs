using System.ComponentModel.DataAnnotations;

namespace Pensieve.Logic.Models.Auth;

public class LogoutModel
{
    [Required]
    public string ClientId { get; set; } = default!;
}
