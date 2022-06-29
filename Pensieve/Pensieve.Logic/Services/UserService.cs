using AutoMapper;
using KarcagS.Common.Helpers;
using KarcagS.Common.Tools.HttpInterceptor;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using KarcagS.Shared.Helpers;
using Microsoft.AspNetCore.Identity;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities;
using Pensieve.Logic.Models;
using Pensieve.Logic.Services.Interfaces;
using System.Globalization;

namespace Pensieve.Logic.Services;

public class UserService : MapperRepository<User, string, string>, IUserService
{
    private readonly UserManager<User> userManager;

    public UserService(DatabaseContext context, ILoggerService logger, IUtilsService<string> utils, IMapper mapper, UserManager<User> userManager) : base(context, logger, utils, mapper, "User")
    {
        this.userManager = userManager;
    }

    public User? GetByEmail(string email) => userManager.Users.SingleOrDefault(user => user.Email == email);

    public User? GetByName(string userName) => userManager.Users.SingleOrDefault(user => user.UserName == userName);

    public User? GetByRefreshToken(string token, string clientId) => GetList(x => x.RefreshTokens.Any(t => t.Token == token && t.ClientId == clientId)).FirstOrDefault();

    public T? GetMappedByName<T>(string userName) => Mapper.Map<T>(GetByName(userName));

    public T GetCurrent<T>() => GetMapped<T>(Utils.GetCurrentUserId() ?? "");

    public bool IsExist(string userName, string email, bool ignoreCurrent)
    {
        return userManager.Users
            .Where(user => ignoreCurrent && user.Id != Utils.GetCurrentUserId())
            .Any(user => user.Email == email || user.UserName == userName);
    }

    public void UpdateImage(byte[] image)
    {
        var user = Utils.GetCurrentUser<User>();
        user.ImageData = image;
        user.ImageTitle = DateTime.Now.ToString(CultureInfo.InvariantCulture);
        Update(user);
    }

    public async Task UpdatePassword(UserPasswordModel model)
    {
        var user = Utils.GetCurrentUser<User>();
        if (await userManager.CheckPasswordAsync(user, model.OldPassword))
        {
            if (model.NewPassword == model.OldPassword)
            {
                throw new ServerException("Passwords must be different");
            }

            var result = await userManager.ChangePasswordAsync(user, model.OldPassword, model.NewPassword);
            if (!result.Succeeded)
            {
                throw new ServerException("Invalid password");
            }
        }
        else
        {
            throw new ServerException("Invalid old password");
        }
    }

    public void Update(string id, UserModel model)
    {
        var user = ObjectHelper.OrElseThrow(Get(id), () => new ServerException("User not found"));

        ExceptionHelper.Throw(user.UserName != model.UserName && ObjectHelper.IsNotNull(GetByName(user.UserName)), $"User already exists with this name: {model.UserName}");

        ExceptionHelper.Throw(user.Email != model.Email && ObjectHelper.IsNotNull(GetByEmail(user.UserName)), $"User already exists with this e-mail address: {model.Email}");

        UpdateByModel(id, model);
    }
}
