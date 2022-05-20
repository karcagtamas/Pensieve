using Microsoft.AspNetCore.Identity;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Enums;

namespace Pensieve.Middlewares;

public static class IdentityDataInitializer
{
    private static readonly List<ServerRole> ROLES = new() { ServerRole.Admin, ServerRole.User };

    public static void SeedRoles(this WebApplication app)
    {
        using var scope = app.Services.CreateScope();
        try
        {
            var roleManager = scope.ServiceProvider.GetRequiredService<RoleManager<Role>>();
            ROLES.ForEach(roleName =>
            {
                if (roleManager.RoleExistsAsync(roleName.ToString()).Result) return;
                var role = new Role
                {
                    Id = Guid.NewGuid().ToString(),
                    Name = roleName.ToString()
                };
                _ = roleManager.CreateAsync(role).Result;
            });
        }
        catch (Exception)
        {
            // ignored
        }
    }
}
