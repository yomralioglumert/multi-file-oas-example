using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Net;
using FastEndpoints;
using Microsoft.AspNetCore.Http.HttpResults;
using Park.ApiBase.Model;





namespace Park.ApiBase.EndpointBase.CreatePet
{

	public class CreatePetRequest {
		[FromBody]
		public Pet Body { get; set; }
	}

	public class CreatePetRequestValidator : Validator<CreatePetRequest> {
		public CreatePetRequestValidator () =>
			RuleFor(b => b.Body).SetValidator(new PetValidator());
	}


	/// <summary>
	/// Create a pet
	/// </summary>
	public class CreatePetEndpointBase<TMapper> :Endpoint<
		CreatePetRequest,
		Pet,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Post("/v1/pets");
			AllowAnonymous();
			Validator<CreatePetRequestValidator>();

		}
	}
}




namespace Park.ApiBase.EndpointBase.DeletePet
{

	public class DeletePetRequest {
		/// <summary>
		/// The id of the pet to delete
		/// </summary>
		public string PetId { get; set; }
	}



	/// <summary>
	/// Delete a pet
	/// </summary>
	public class DeletePetEndpointBase<TMapper> :Endpoint<
		DeletePetRequest,
		Object,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Delete("/v1/pets/{petId}");
			AllowAnonymous();

		}
	}
}




namespace Park.ApiBase.EndpointBase.GetPetById
{

	public class GetPetByIdRequest {
		/// <summary>
		/// The id of the pet to retrieve
		/// </summary>
		public string PetId { get; set; }
	}



	/// <summary>
	/// Get a specific pet
	/// </summary>
	public class GetPetByIdEndpointBase<TMapper> :Endpoint<
		GetPetByIdRequest,
		Pet,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Get("/v1/pets/{petId}");
			AllowAnonymous();

		}
	}
}




namespace Park.ApiBase.EndpointBase.ListPets
{

	public class ListPetsRequest {
		/// <summary>
		/// How many items to return at one time (max 100)
		/// </summary>
		public int Limit { get; set; }
	}



	/// <summary>
	/// List all pets
	/// </summary>
	public class ListPetsEndpointBase<TMapper> :Endpoint<
		ListPetsRequest,
		List<Pet>,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Get("/v1/pets");
			AllowAnonymous();

		}
	}
}




namespace Park.ApiBase.EndpointBase.UpdatePet
{

	public class UpdatePetRequest {
		/// <summary>
		/// The id of the pet to update
		/// </summary>
		public string PetId { get; set; }
		[FromBody]
		public Pet Body { get; set; }
	}

	public class UpdatePetRequestValidator : Validator<UpdatePetRequest> {
		public UpdatePetRequestValidator () =>
			RuleFor(b => b.Body).SetValidator(new PetValidator());
	}


	/// <summary>
	/// Update a pet
	/// </summary>
	public class UpdatePetEndpointBase<TMapper> :Endpoint<
		UpdatePetRequest,
		Pet,
		TMapper> where TMapper
		: class, IMapper {
		public override void Configure() {
			Put("/v1/pets/{petId}");
			AllowAnonymous();
			Validator<UpdatePetRequestValidator>();

		}
	}
}
