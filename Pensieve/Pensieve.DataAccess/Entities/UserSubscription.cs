using KarcagS.Common.Attributes;
using System.ComponentModel.DataAnnotations;

namespace Pensieve.DataAccess.Entities;

public class UserSubscription
{
    [Required]
    public long SubscriptionId { get; set; }

    [Required]
    [User(onlyInit: true)]
    public string UserId { get; set; } = default!;

    public virtual Subscription Subscription { get; set; } = default!;
    public virtual User User { get; set; } = default!;
}
