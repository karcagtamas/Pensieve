using KarcagS.Common.Attributes;
using KarcagS.Common.Tools.Entities;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Pensieve.DataAccess.Entities.MemoryMaker;

public class MemoryShareFlow : IEntity<string>
{
    [Key]
    public string Id { get; set; } = default!;

    [Required]
    [User(onlyInit: true)]
    public string SenderId { get; set; } = default!;

    [Required]
    public string ReceiverId { get; set; } = default!;

    [Required]
    public DateTime SentData { get; set; }

    public DateTime? Answered { get; set; }

    public bool? Answer { get; set; }

    public virtual User Sender { get; set; } = default!;
    public virtual User Receiver { get; set; } = default!;
}
