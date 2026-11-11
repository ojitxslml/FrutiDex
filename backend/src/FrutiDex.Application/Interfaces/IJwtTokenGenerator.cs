using FrutiDex.Domain.Entities;

namespace FrutiDex.Application.Interfaces;

public interface IJwtTokenGenerator
{
    string GenerateToken(User user);
}

