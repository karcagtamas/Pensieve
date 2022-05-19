using KarcagS.Common.Attributes;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities;

public class UserSubscription
{
    [Key]
    public long SubscriptionId { get; set; }

    [Key]
    [User(onlyInit: true)]
    public long UserId { get; set; }

    public virtual Subscription Subscription { get; set; } = default!;
    public virtual User User { get; set; } = default!;
}
