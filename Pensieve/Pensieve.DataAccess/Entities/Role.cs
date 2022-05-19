using KarcagS.Common.Tools.Entities;
using Microsoft.AspNetCore.Identity;

namespace Pensieve.DataAccess.Entities;

public class Role : IdentityRole<string>, IEntity<string>
{
}
