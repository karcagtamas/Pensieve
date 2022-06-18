using System.ComponentModel.DataAnnotations;

namespace Pensieve.Logic.Models.Auth;

public class RegistrationModel
{
    [Required(ErrorMessage = "User Name is required")]
    public string UserName { get; set; } = default!;

    [Required(ErrorMessage = "E-mail is required")]
    public string Email { get; set; } = default!;

    [Required(ErrorMessage = "Password is required")]
    public string Password { get; set; } = default!;

    [Required(ErrorMessage = "Full Name is required")]
    public string FullName { get; set; } = default!;

    [Required(ErrorMessage = "Birthday is required")]
    public DateTime BirthDay { get; set; } = default!;
}
