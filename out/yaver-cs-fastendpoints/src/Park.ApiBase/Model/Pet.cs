using System.Collections.Generic;
using System.Runtime.Serialization;
using System.Text;
using System.Text.Json.Serialization;
using FluentValidation;

namespace Park.ApiBase.Model;

public class Pet
{
		public long Id { get; set; } // true
		public string Name { get; set; } // true
		public string? Tag { get; set; } // false
}

public class PetValidator : Validator<Pet> {
	public PetValidator() {
		RuleFor(x => x.Id).NotNull();
		RuleFor(x => x.Name).NotNull();
		RuleFor(x => x.Name).NotEmpty();
	}
}




