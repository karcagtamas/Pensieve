using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Pensieve.Logic.DTOs;
using Pensieve.Logic.Models;
using Pensieve.Logic.Services.Interfaces;

namespace Pensieve.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class UserController
{
    private readonly IUserService userService;

    public UserController(IUserService userService)
    {
        this.userService = userService;
    }

    [HttpGet]
    public List<UserListDTO> GetAll()
    {
        return userService.GetAllMapped<UserListDTO>().ToList();
    }

    [HttpGet("{id}")]
    public UserDTO Get(string id)
    {
        return userService.GetMapped<UserDTO>(id);
    }

    [HttpPut("{id}")]
    public void Update(string id, [FromBody] UserModel model)
    {
        userService.Update(id, model);
    }

    [HttpGet("Current")]
    public UserDTO Current()
    {
        return userService.GetCurrent<UserDTO>();
    }

    [HttpGet("Exists")]
    public bool Exists([FromQuery] string userName, [FromQuery] string email)
    {
        return userService.IsExist(userName, email, true);
    }

    [HttpPut("Image")]
    public void UpdateImage([FromBody] byte[] image)
    {
        userService.UpdateImage(image);
    }

    [HttpPut("Password")]
    public async Task UpdatePassword([FromBody] UserPasswordModel model)
    {
        await userService.UpdatePassword(model);
    }
}
