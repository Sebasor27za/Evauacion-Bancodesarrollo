using Application.DTOs;
using Application.Interfaces;
using Application.Exceptions;
using Application.Validators;
using Domain.Entities;

namespace Application.Students;

public class StudentService
{
    private readonly IStudentRepository _studentRepository;

    public StudentService(IStudentRepository studentRepository)
    {
        _studentRepository = studentRepository;
    }

    public Task<List<StudentDto>> GetAllAsync()
        => _studentRepository.GetListAsync(); 

    public Task<List<StudentDto>> GetActiveAsync()
        => _studentRepository.GetListAsync(s => s.Active);

    public async Task<StudentDto> AddAsync(CreateStudentDto dto)
    {
        var errors = CreateStudentValidator.Validate(dto).ToList();
        if (errors.Count > 0)
            throw new ValidationException(errors);

        return await _studentRepository.AddAsync(dto);
    }
}