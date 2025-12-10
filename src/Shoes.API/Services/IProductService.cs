using Shoes.API.DTOs.Product;

namespace Shoes.API.Services;

public interface IProductService
{
    Task<ProductDto?> GetByIdAsync(int id);
    Task<List<ProductDto>> GetAllAsync(ProductFilterDto filter);
    Task<ProductDto> CreateAsync(CreateProductDto createDto);
    Task<ProductDto> UpdateAsync(int id, UpdateProductDto updateDto);
    Task DeleteAsync(int id);
    Task<List<ProductDto>> GetBestSellersAsync(int count = 10);
}

