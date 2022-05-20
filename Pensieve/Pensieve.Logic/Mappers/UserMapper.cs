using AutoMapper;
using Pensieve.DataAccess.Entities;
using Pensieve.Logic.DTOs;
using Pensieve.Logic.DTOs.Auth;
using Pensieve.Logic.Models;

namespace Pensieve.Logic.Mappers;

public class UserMapper : Profile
{
    public UserMapper()
    {
        CreateMap<User, UserDTO>();
        CreateMap<User, UserListDTO>();
        CreateMap<User, UserTokenDTO>();
        CreateMap<UserModel, User>();
    }
}
