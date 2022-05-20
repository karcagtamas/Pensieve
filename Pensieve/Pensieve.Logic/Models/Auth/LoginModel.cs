using System.ComponentModel.DataAnnotations;

namespace Pensieve.Logic.Models.Auth;

public class LoginModel
{
    [Required(ErrorMessage = "User Name is required")]
    public string UserName { get; set; } = default!;

    [Required(ErrorMessage = "Password is required")]
    public string Password { get; set; } = default!;
}