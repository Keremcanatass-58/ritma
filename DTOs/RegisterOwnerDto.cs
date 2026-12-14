namespace Ritma.Api.DTOs;

public class RegisterOwnerDto
{
    public string BusinessName { get; set; } = string.Empty;
    public string? BusinessPhone { get; set; }
    public string? BusinessEmail { get; set; }
    public string? BusinessAddress { get; set; }
    public string FullName { get; set; } = string.Empty;
    public string Email { get; set; } = string.Empty;
    public string Password { get; set; } = string.Empty;
}
