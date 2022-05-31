namespace Pensieve.FileDataAccess.Configurations;

public class MongoConfiguration
{
    public string ConnectionString { get; set; } = default!;
    public string DatabaseName { get; set; } = default!;
    public MongoCollectionConfiguration CollectionNames { get; set; } = default!;
}
