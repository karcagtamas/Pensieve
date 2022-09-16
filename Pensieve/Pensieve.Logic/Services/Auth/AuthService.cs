using KarcagS.Common.Tools.HttpInterceptor;
using KarcagS.Common.Tools.Services;
using Microsoft.AspNetCore.Identity;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.DataAccess.Enums;
using Pensieve.Logic.DTOs.Auth;
using Pensieve.Logic.Models.Auth;
using Pensieve.Logic.Services.Auth.Interfaces;
using Pensieve.Logic.Services.Interfaces;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.Auth;

public class AuthService : IAuthService
{
    private readonly DatabaseContext dbContext;
    private readonly UserManager<User> userManager;
    private readonly RoleManager<Role> roleManager;
    private readonly IUserService userService;
    private readonly ITokenService tokenService;
    private readonly IUtilsService<string> utils;
    private readonly ITimelineService timelineService;

    public AuthService(DatabaseContext dbContext, UserManager<User> userManager, RoleManager<Role> roleManager, IUserService userService, ITokenService tokenService, IUtilsService<string> utils, ITimelineService timelineService)
    {
        this.dbContext = dbContext;
        this.timelineService = timelineService;
        this.userManager = userManager;
        this.roleManager = roleManager;
        this.userService = userService;
        this.tokenService = tokenService;
        this.utils = utils;
    }

    public async Task<TokenDTO> Login(LoginModel model)
    {
        var user = userManager.Users.SingleOrDefault(u => u.UserName == model.UserName);

        if (user is null)
        {
            throw new ServerException("User not found");
        }

        if (user.Disabled)
        {
            throw new ServerException("User is disabled");
        }

        if (!await userManager.CheckPasswordAsync(user, model.Password))
            throw new ServerException("Incorrect username or password");

        user.LastLogin = DateTime.Now;

        userService.Update(user);
        userService.Persist();

        return await CreateTokensAndSave(user, Guid.NewGuid().ToString());
    }

    public async Task Register(RegistrationModel model)
    {
        if (userService.IsExist(model.UserName, model.Email, false))
        {
            throw new ServerException("User already created");
        }

        var user = new User
        {
            Id = Guid.NewGuid().ToString(),
            UserName = model.UserName,
            FullName = model.FullName,
            Email = model.Email,
            LastLogin = DateTime.Now,
            Registration = DateTime.Now,
            Disabled = false,
            BirthDay = model.BirthDay
        };

        var result = await userManager.CreateAsync(user, model.Password);

        await AddDefaultRoleByResult(result, user);

        // Create initial private timeline
        CreateInitialTimeline(user);
    }

    public void Logout(string clientId)
    {
        var user = utils.GetCurrentUser<User>();

        if (user is null)
        {
            throw new ServerException("User does not exist");
        }

        InvalidateRefreshTokens(user, clientId);

        userService.Update(user);
        userService.Persist();
    }

    private void InvalidateRefreshTokens(User user, string? clientId)
    {
        user.RefreshTokens.Where(x => x.IsActive && (clientId == null || x.ClientId == clientId)).ToList().ForEach(token => token.Revoked = DateTime.Now);
    }

    private async Task AddDefaultRoleByResult(IdentityResult result, User user)
    {
        if (!result.Succeeded)
        {
            throw new ArgumentException(result.Errors.FirstOrDefault()?.Description);
        }
        else
        {
            if (await roleManager.RoleExistsAsync(ServerRole.User.ToString()))
            {
                await userManager.AddToRoleAsync(user, ServerRole.User.ToString());
            }
        }
    }

    private void CreateInitialTimeline(User user)
    {
        var initialTimeline = new Timeline
        {
            Private = true,
            CreatorId = user.Id,
            Creation = DateTime.Now,
        };
        dbContext.Set<Timeline>().Add(initialTimeline);
        dbContext.SaveChanges();
        var userTimeline = new UserTimeline
        {
            UserId = user.Id,
            TimelineId = initialTimeline.Id
        };
        dbContext.Set<UserTimeline>().Add(userTimeline);
        dbContext.SaveChanges();
    }

    private async Task<TokenDTO> CreateTokensAndSave(User user, string clientId)
    {
        var refreshToken = user.RefreshTokens.FirstOrDefault(t => t.IsActive && t.ClientId == clientId);
        if (refreshToken is null)
        {
            refreshToken = tokenService.BuildRefreshToken(clientId);
            user.RefreshTokens.Add(refreshToken);
            userService.Update(user);
            userService.Persist();
        }

        return new TokenDTO
        {
            AccessToken = tokenService.BuildAccessToken(userService.GetMapped<UserTokenDTO>(user.Id),
                await userManager.GetRolesAsync(user)),
            RefreshToken = refreshToken.Token,
            ClientId = clientId,
            UserId = user.Id
        };
    }
}
