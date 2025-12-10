using Shoes.API.DTOs.Product;
using Shoes.API.Models;

namespace Shoes.API.Repositories;

public interface IProductRepository
{
    Task<Product?> GetByIdAsync(int id);
    Task<List<Product>> GetAllAsync(ProductFilterDto filter);
    Task<Product> CreateAsync(Product product);
    Task UpdateAsync(Product product);
    Task DeleteAsync(int id);
    Task<List<Product>> GetBestSellersAsync(int count = 10);
}

