using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Net;
using FastEndpoints;
using Microsoft.AspNetCore.Http.HttpResults;
using Park.ApiBase.Model;





namespace Park.ApiBase.EndpointBase.CreateShop
{

	public class CreateShopRequest {
		[FromBody]
		public Shop Body { get; set; }
	}

	public class CreateShopRequestValidator : Validator<CreateShopRequest> {
		public CreateShopRequestValidator () =>
			RuleFor(b => b.Body).SetValidator(new ShopValidator());
	}


	/// <summary>
	/// Create a shop
	/// </summary>
	public class CreateShopEndpointBase<TMapper> :Endpoint<
		CreateShopRequest,
		Shop,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Post("/v1/shops");
			AllowAnonymous();
			Validator<CreateShopRequestValidator>();

		}
	}
}




namespace Park.ApiBase.EndpointBase.DeleteShop
{

	public class DeleteShopRequest {
		/// <summary>
		/// The id of the shop to delete
		/// </summary>
		public string ShopId { get; set; }
	}



	/// <summary>
	/// Delete a shop
	/// </summary>
	public class DeleteShopEndpointBase<TMapper> :Endpoint<
		DeleteShopRequest,
		Object,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Delete("/v1/shops/{shopId}");
			AllowAnonymous();

		}
	}
}




namespace Park.ApiBase.EndpointBase.GetShopById
{

	public class GetShopByIdRequest {
		/// <summary>
		/// The id of the shop to retrieve
		/// </summary>
		public string ShopId { get; set; }
	}



	/// <summary>
	/// Get a specific shop
	/// </summary>
	public class GetShopByIdEndpointBase<TMapper> :Endpoint<
		GetShopByIdRequest,
		Shop,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Get("/v1/shops/{shopId}");
			AllowAnonymous();

		}
	}
}




namespace Park.ApiBase.EndpointBase.ListShops
{

	public class ListShopsRequest {
		/// <summary>
		/// How many items to return at one time (max 100)
		/// </summary>
		public int Limit { get; set; }
	}



	/// <summary>
	/// List all shops
	/// </summary>
	public class ListShopsEndpointBase<TMapper> :Endpoint<
		ListShopsRequest,
		List<Shop>,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Get("/v1/shops");
			AllowAnonymous();

		}
	}
}




namespace Park.ApiBase.EndpointBase.UpdateShop
{

	public class UpdateShopRequest {
		/// <summary>
		/// The id of the shop to update
		/// </summary>
		public string ShopId { get; set; }
		[FromBody]
		public Shop Body { get; set; }
	}

	public class UpdateShopRequestValidator : Validator<UpdateShopRequest> {
		public UpdateShopRequestValidator () =>
			RuleFor(b => b.Body).SetValidator(new ShopValidator());
	}


	/// <summary>
	/// Update a shop
	/// </summary>
	public class UpdateShopEndpointBase<TMapper> :Endpoint<
		UpdateShopRequest,
		Shop,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Put("/v1/shops/{shopId}");
			AllowAnonymous();
			Validator<UpdateShopRequestValidator>();

		}
	}
}
