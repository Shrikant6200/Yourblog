using System;
using System.Security.Cryptography;
using System.Text;

/// <summary>
/// Security helper class for password hashing.
/// </summary>
public class Security
{
    public static string HashPassword(string password)
    {
        using (SHA256 sha256 = SHA256.Create())
        {
            byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
            // Return Base64 string to fit in 50 chars (approx 44 chars)
            return Convert.ToBase64String(bytes);
        }
    }
}
