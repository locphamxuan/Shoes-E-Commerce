using AutoMapper;
using Shoes.API.DTOs.Product;
using Shoes.API.Models;
using Shoes.API.Repositories;

namespace Shoes.API.Services;

public class ProductService : IProductService
{
    private readonly IProductRepository _productRepository;
    private readonly IMapper _mapper;

    public ProductService(IProductRepository productRepository, IMapper mapper)
    {
        _productRepository = productRepository;
        _mapper = mapper;
    }

    public async Task<ProductDto?> GetByIdAsync(int id)
    {
        var product = await _productRepository.GetByIdAsync(id);
        return product == null ? null : _mapper.Map<ProductDto>(product);
    }

    public async Task<List<ProductDto>> GetAllAsync(ProductFilterDto filter)
    {
        var products = await _productRepository.GetAllAsync(filter);
        return _mapper.Map<List<ProductDto>>(products);
    }

    public async Task<ProductDto> CreateAsync(CreateProductDto createDto)
    {
        var product = _mapper.Map<Product>(createDto);
        var created = await _productRepository.CreateAsync(product);
        return _mapper.Map<ProductDto>(created);
    }

    public async Task<ProductDto> UpdateAsync(int id, UpdateProductDto updateDto)
    {
        var product = await _productRepository.GetByIdAsync(id);
        if (product == null)
        {
            throw new Exception("Product not found");
        }

        _mapper.Map(updateDto, product);
        await _productRepository.UpdateAsync(product);
        return _mapper.Map<ProductDto>(product);
    }

    public async Task DeleteAsync(int id)
    {
        await _productRepository.DeleteAsync(id);
    }

    public async Task<List<ProductDto>> GetBestSellersAsync(int count = 10)
    {
        var products = await _productRepository.GetBestSellersAsync(count);
        return _mapper.Map<List<ProductDto>>(products);
    }
}

