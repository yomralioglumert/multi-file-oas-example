using System.Collections.Generic;
using System.Runtime.Serialization;
using System.Text;
using System.Text.Json.Serialization;
using FluentValidation;

namespace Park.ApiBase.Model;

public class Error
{
		public int Code { get; set; } // true
		public string Message { get; set; } // true
}

public class ErrorValidator : Validator<Error> {
	public ErrorValidator() {
		RuleFor(x => x.Code).NotNull();
		RuleFor(x => x.Message).NotNull();
		RuleFor(x => x.Message).NotEmpty();
	}
}




