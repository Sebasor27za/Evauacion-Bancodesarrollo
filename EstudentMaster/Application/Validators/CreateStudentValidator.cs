using Application.DTOs;

namespace Application.Validators;

public static class CreateStudentValidator
{
    public static IEnumerable<string> Validate(CreateStudentDto dto)
    {
        if (string.IsNullOrWhiteSpace(dto.Name))
            yield return "Name is required.";

        if (dto.Name?.Length > 200)
            yield return "Name must not exceed 200 characters.";

        if (dto.Description?.Length > 1000)
            yield return "Description must not exceed 1000 characters.";
    }
}