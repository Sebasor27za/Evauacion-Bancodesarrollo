using Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Infrastructure.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options)
    {
    }

    public DbSet<Student> Students => Set<Student>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Student>(entity =>
        {
            entity.ToTable("Students");
            entity.HasKey(student => student.Id);

            entity.Property(student => student.Name)
                .HasMaxLength(200)
                .IsRequired();

            entity.Property(student => student.Description)
                .HasMaxLength(1000)
                .IsRequired();

            entity.Property(student => student.Active)
                .IsRequired();
        });
    }
}
