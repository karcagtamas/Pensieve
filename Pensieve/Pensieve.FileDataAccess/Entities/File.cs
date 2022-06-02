using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Pensieve.FileDataAccess.Entities;

public class File : IMongoEntity
{
    [BsonId]
    [BsonRepresentation(BsonType.ObjectId)]
    public string Id { get; set; } = default!;

    public string EntityId { get; set; } = default!;

    public string Name { get; set; } = default!;

    public string Extension { get; set; } = default!;

    public int Size { get; set; }

    public byte[] Content { get; set; } = default!;
}
