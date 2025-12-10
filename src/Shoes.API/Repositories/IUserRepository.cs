using Shoes.API.Models;

namespace Shoes.API.Repositories;

public interface IUserRepository
{
    Task<User?> GetByEmailAsync(string email);
    Task<User?> GetByIdAsync(int id);
    Task<User> CreateAsync(User user);
    Task<List<User>> GetAllAsync();
    Task UpdateAsync(User user);
}

