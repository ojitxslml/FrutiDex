using System.Security.Claims;
using FrutiDex.Application.Dtos.Favorite;
using FrutiDex.Application.Interfaces;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace FrutiDex.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class FavoritesController : ControllerBase
{
    private readonly IFavoriteService _favoriteService;

    public FavoritesController(IFavoriteService favoriteService)
    {
        _favoriteService = favoriteService;
    }

    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<FavoriteResponseDto>>> GetMyFavorites([FromQuery] string lang = "es", CancellationToken cancellationToken = default)
    {
        var userId = GetCurrentUserId();
        var favorites = await _favoriteService.GetUserFavoritesAsync(userId, lang, cancellationToken);
        return Ok(favorites);
    }

    [HttpPost("{varietyId:int}")]
    public async Task<ActionResult<FavoriteResponseDto>> AddFavorite(int varietyId, [FromQuery] string lang = "es", CancellationToken cancellationToken = default)
    {
        var userId = GetCurrentUserId();
        try
        {
            var result = await _favoriteService.AddFavoriteAsync(userId, varietyId, lang, cancellationToken);
            return Ok(result);
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(new { error = ex.Message });
        }
    }

    [HttpDelete("{varietyId:int}")]
    public async Task<IActionResult> RemoveFavorite(int varietyId, CancellationToken cancellationToken = default)
    {
        var userId = GetCurrentUserId();
        var removed = await _favoriteService.RemoveFavoriteAsync(userId, varietyId, cancellationToken);
        if (!removed)
        {
            return NotFound(new { error = "La variedad no estaba en tus favoritos." });
        }

        return NoContent();
    }

    [HttpGet("{varietyId:int}/status")]
    public async Task<ActionResult<object>> IsFavorite(int varietyId, CancellationToken cancellationToken = default)
    {
        var userId = GetCurrentUserId();
        var isFavorite = await _favoriteService.IsFavoriteAsync(userId, varietyId, cancellationToken);
        return Ok(new { varietyId, isFavorite });
    }

    private int GetCurrentUserId()
    {
        var claim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
        if (string.IsNullOrEmpty(claim) || !int.TryParse(claim, out var userId))
        {
            throw new UnauthorizedAccessException("Usuario no autenticado o token sin ID válido.");
        }
        return userId;
    }
}

