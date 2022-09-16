using KarcagS.Common.Tools;

namespace Pensieve.FileDataAccess.Configurations;

public class CollectionConfiguration : MongoCollectionConfiguration
{
    public string Files { get; set; } = default!;
}
