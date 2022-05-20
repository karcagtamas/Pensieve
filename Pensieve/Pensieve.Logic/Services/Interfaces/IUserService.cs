using KarcagS.Common.Tools.Repository;
using Pensieve.DataAccess.Entities;
using Pensieve.Logic.Models;

namespace Pensieve.Logic.Services.Interfaces;

public interface IUserService : IMapperRepository<User, string>
{
    User? GetByName(string userName);
    T? GetMappedByName<T>(string userName);
    User? GetByEmail(string email);
    User? GetByRefreshToken(string token, string clientId);
    T GetCurrent<T>();
    bool IsExist(string userName, string email, bool ignoreCurrent);
    void UpdateImage(byte[] image);
    Task UpdatePassword(UserPasswordModel model);
    void Update(string id, UserModel model);
}
