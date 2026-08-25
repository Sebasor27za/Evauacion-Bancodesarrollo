using Application.DTOs;
using Application.Exceptions;
using Application.Interfaces;
using Application.Students;
using Infrastructure.Data;
using Infrastructure.Repositories;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

var connectionString = builder.Configuration.GetConnectionString("DefaultConnection")
    ?? "Data Source=estudentmaster.db";

builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseSqlite(connectionString));
builder.Services.AddScoped<IStudentRepository, StudentRepository>();
builder.Services.AddScoped<StudentService>();
builder.Services.AddCors(options =>
{
    options.AddPolicy("AngularApp", policy =>
    {
        policy
            .WithOrigins("http://localhost:4200")
            .AllowAnyHeader()
            .AllowAnyMethod();
    });
});
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseCors("AngularApp");

using (var scope = app.Services.CreateScope())
{
    var dbContext = scope.ServiceProvider.GetRequiredService<AppDbContext>();
    dbContext.Database.Migrate();
}

app.MapGet("/students", async (StudentService service, bool? active) =>
{
    var students = active is true
        ? await service.GetActiveAsync()
        : await service.GetAllAsync();

    return Results.Ok(students);
})
.WithName("GetStudents")
.WithOpenApi();

app.MapPost("/students", async (CreateStudentDto dto, StudentService service) =>
{
    try
    {
        var student = await service.AddAsync(dto);
        return Results.Created($"/students/{student.Id}", student);
    }
    catch (ValidationException exception)
    {
        return Results.BadRequest(new { errors = exception.Errors });
    }
})
.WithName("CreateStudent")
.WithOpenApi();

app.Run();
