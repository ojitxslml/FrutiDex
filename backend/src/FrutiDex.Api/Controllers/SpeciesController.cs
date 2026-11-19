using FrutiDex.Application.Dtos;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using FrutiDex.Application.Dtos.Species;
using FrutiDex.Application.Interfaces;

namespace FrutiDex.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class SpeciesController : ControllerBase
{
    private readonly ISpeciesService _speciesService;

    public SpeciesController(ISpeciesService speciesService)
    {
        _speciesService = speciesService;
    }

    /// <summary>
    /// Obtiene el catálogo completo de especies frutales.
    /// </summary>
    /// <param name="lang">Código de idioma (es, en, pt). Por defecto: es</param>
    [HttpGet]
    [AllowAnonymous]
    public async Task<ActionResult<IReadOnlyList<SpeciesResponseDto>>> GetAll(
        [FromQuery] string lang = "es", 
        CancellationToken cancellationToken = default)
    {
        var result = await _speciesService.GetAllSpeciesAsync(lang, cancellationToken);
        return Ok(result);
    }

    /// <summary>
    /// Obtiene el detalle de una especie por su identificador.
    /// </summary>
    [HttpGet("{id:int}")]
    [AllowAnonymous]
    public async Task<ActionResult<SpeciesResponseDto>> GetById(
        int id, 
        [FromQuery] string lang = "es", 
        CancellationToken cancellationToken = default)
    {
        var result = await _speciesService.GetSpeciesByIdAsync(id, lang, cancellationToken);
        if (result == null)
            return NotFound(new { message = $"No se encontró la especie con ID {id}." });

        return Ok(result);
    }

    /// <summary>
    /// Crea una nueva especie con sus traducciones (Requiere rol Admin).
    /// </summary>
    [HttpPost]
    [Authorize(Roles = "Admin")]
    public async Task<ActionResult<SpeciesResponseDto>> Create(
        [FromBody] CreateSpeciesRequestDto request, 
        CancellationToken cancellationToken = default)
    {
        var created = await _speciesService.CreateSpeciesAsync(request, cancellationToken);
        return CreatedAtAction(nameof(GetById), new { id = created.Id }, created);
    }

    /// <summary>
    /// Actualiza los datos o traducciones de una especie (Requiere rol Admin).
    /// </summary>
    [HttpPut("{id:int}")]
    [Authorize(Roles = "Admin")]
    public async Task<ActionResult<SpeciesResponseDto>> Update(
        int id, 
        [FromBody] UpdateSpeciesRequestDto request, 
        CancellationToken cancellationToken = default)
    {
        var updated = await _speciesService.UpdateSpeciesAsync(id, request, cancellationToken);
        if (updated == null)
            return NotFound(new { message = $"No se encontró la especie con ID {id}." });

        return Ok(updated);
    }

    [HttpPut("{id:int}/image")]
    [Authorize(Roles = "Admin")]
    public async Task<IActionResult> UpdateImage(
        int id, [FromBody] UpdateImageRequest request, CancellationToken cancellationToken = default)
    {
        var updated = await _speciesService.UpdateImageUrlAsync(id, request.ImageUrl!.Trim(), cancellationToken);
        return updated ? NoContent() : NotFound();
    }

    /// <summary>
    /// Elimina una especie del catálogo (Requiere rol Admin).
    /// </summary>
    [HttpDelete("{id:int}")]
    [Authorize(Roles = "Admin")]
    public async Task<IActionResult> Delete(int id, CancellationToken cancellationToken = default)
    {
        var deleted = await _speciesService.DeleteSpeciesAsync(id, cancellationToken);
        if (!deleted)
            return NotFound(new { message = $"No se encontró la especie con ID {id}." });

        return NoContent();
    }
}

