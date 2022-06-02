using Pensieve.FileDataAccess.Entities;
using System.Linq.Expressions;

namespace Pensieve.Logic.Common.Interfaces;

public interface IMongoCollectionService<T> where T : IMongoEntity
{
    List<T> Get();
    T? Get(string id);
    T? Get(Expression<Func<T, bool>> where);
    void Insert(T entity);
    void InsertByModel<M>(M model);
}
