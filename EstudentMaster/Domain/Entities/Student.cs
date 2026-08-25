namespace Domain.Entities;

public class Student
{
    public int Id { get; private set; }
    public string Name { get; private set; } = string.Empty;
    public bool Active { get; private set; }
    public string Description { get; private set; } = string.Empty;

    protected Student() { }

    public Student(string name, string description, bool active = true)
    {
        if (string.IsNullOrWhiteSpace(name))
            throw new ArgumentException("Student name is required.", nameof(name));

        Name = name.Trim();
        Description = description?.Trim() ?? string.Empty;
        Active = active;
    }

    public void Activate() => Active = true;
    public void Deactivate() => Active = false;

    public void UpdateDescription(string description)
    {
        Description = description?.Trim() ?? string.Empty;
    }
}