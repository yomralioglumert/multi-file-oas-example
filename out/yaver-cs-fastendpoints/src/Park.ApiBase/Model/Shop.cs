using System.Collections.Generic;
using System.Runtime.Serialization;
using System.Text;
using System.Text.Json.Serialization;
using FluentValidation;

namespace Park.ApiBase.Model;

public class Shop
{
		public string? Address { get; set; } // false
		public string? Description { get; set; } // false
		public long Id { get; set; } // true
		public string Name { get; set; } // true
}

public class ShopValidator : Validator<Shop> {
	public ShopValidator() {
		RuleFor(x => x.Id).NotNull();
		RuleFor(x => x.Name).NotNull();
		RuleFor(x => x.Name).NotEmpty();
	}
}




