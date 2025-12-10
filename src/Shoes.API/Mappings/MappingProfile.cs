using AutoMapper;
using Shoes.API.DTOs.Cart;
using Shoes.API.DTOs.Order;
using Shoes.API.DTOs.Product;
using Shoes.API.Models;

namespace Shoes.API.Mappings;

public class MappingProfile : Profile
{
    public MappingProfile()
    {
        CreateMap<Product, ProductDto>()
            .ForMember(dest => dest.CategoryName, opt => opt.MapFrom(src => src.Category.Name));

        CreateMap<CreateProductDto, Product>();
        CreateMap<UpdateProductDto, Product>();

        CreateMap<CartItem, CartItemDto>()
            .ForMember(dest => dest.Product, opt => opt.MapFrom(src => src.Product));

        CreateMap<Order, OrderDto>();
        CreateMap<OrderItem, OrderItemDto>()
            .ForMember(dest => dest.ProductTitle, opt => opt.MapFrom(src => src.Product.ProductTitle))
            .ForMember(dest => dest.ProductImage, opt => opt.MapFrom(src => 
                string.IsNullOrEmpty(src.Product.Images) 
                    ? string.Empty 
                    : src.Product.Images.Split(new char[] { ',' }, StringSplitOptions.None)[0]));
    }
}

