using System.Linq.Expressions;
using Application.DTOs;
using Domain.Entities;

namespace Application.Interfaces;

public interface IStudentRepository
{
    Task<List<StudentDto>> GetListAsync(Expression<Func<Student, bool>>? filter = null);

    Task<StudentDto> AddAsync(CreateStudentDto dto);
}