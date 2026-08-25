using System.Linq.Expressions;
using Application.DTOs;
using Application.Interfaces;
using Domain.Entities;
using Infrastructure.Data;
using Microsoft.EntityFrameworkCore;

namespace Infrastructure.Repositories;

public class StudentRepository : IStudentRepository
{
    private readonly AppDbContext _dbContext;

    public StudentRepository(AppDbContext dbContext)
    {
        _dbContext = dbContext;
    }

    public Task<List<StudentDto>> GetListAsync(Expression<Func<Student, bool>>? filter = null)
    {
        IQueryable<Student> query = _dbContext.Students.AsNoTracking();

        if (filter is not null)
            query = query.Where(filter);

        return query
            .OrderBy(student => student.Id)
            .Select(student => new StudentDto
            {
                Id = student.Id,
                Name = student.Name,
                Active = student.Active,
                Description = student.Description
            })
            .ToListAsync();
    }

    public async Task<StudentDto> AddAsync(CreateStudentDto dto)
    {
        var student = new Student(dto.Name, dto.Description, dto.Active);

        _dbContext.Students.Add(student);
        await _dbContext.SaveChangesAsync();

        return new StudentDto
        {
            Id = student.Id,
            Name = student.Name,
            Active = student.Active,
            Description = student.Description
        };
    }
}
