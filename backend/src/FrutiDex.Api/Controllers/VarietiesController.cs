using FrutiDex.Application.Dtos;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using FrutiDex.Application.Dtos.Variety;
using FrutiDex.Application.Interfaces;
using FrutiDex.Domain.Enums;

namespace FrutiDex.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class VarietiesController : ControllerBase
{
    private readonly IVarietyService _varietyService;

    public VarietiesController(IVarietyService varietyService)
    {
        _varietyService = varietyService;
    }

    /// <summary>
    /// Obtiene todas las variedades comerciales registradas en el catálogo.
    /// </summary>
    [HttpGet]
    [AllowAnonymous]
    public async Task<ActionResult<IReadOnlyList<VarietyResponseDto>>> GetAll(
        [FromQuery] string lang = "es", 
        CancellationToken cancellationToken = default)
    {
        var result = await _varietyService.GetAllVarietiesAsync(lang, cancellationToken);
        return Ok(result);
    }

    /// <summary>
    /// Obtiene la ficha técnica completa de una variedad específica por su ID.
    /// </summary>
    [HttpGet("{id:int}")]
    [AllowAnonymous]
    public async Task<ActionResult<VarietyResponseDto>> GetById(
        int id, 
        [FromQuery] string lang = "es", 
        CancellationToken cancellationToken = default)
    {
        var result = await _varietyService.GetVarietyByIdAsync(id, lang, cancellationToken);
        if (result == null)
            return NotFound(new { message = $"No se encontró la variedad con ID {id}." });

        return Ok(result);
    }

    /// <summary>
    /// Obtiene todas las variedades asociadas a una especie frutal (ej. todas las cerezas).
    /// </summary>
    [HttpGet("by-species/{speciesId:int}")]
    [AllowAnonymous]
    public async Task<ActionResult<IReadOnlyList<VarietyResponseDto>>> GetBySpecies(
        int speciesId, 
        [FromQuery] string lang = "es", 
        CancellationToken cancellationToken = default)
    {
        var result = await _varietyService.GetVarietiesBySpeciesAsync(speciesId, lang, cancellationToken);
        return Ok(result);
    }

    /// <summary>
    /// Filtra qué variedades comerciales están en su semana óptima de cosecha.
    /// </summary>
    /// <param name="week">Número de semana del año (1 a 52)</param>
    /// <param name="hemisphere">Hemisferio (South = 1, North = 2). Por defecto: South</param>
    /// <param name="lang">Idioma para las descripciones</param>
    [HttpGet("harvest-calendar")]
    [AllowAnonymous]
    public async Task<ActionResult<IReadOnlyList<VarietyResponseDto>>> GetByHarvestCalendar(
        [FromQuery] int week, 
        [FromQuery] Hemisphere hemisphere = Hemisphere.South, 
        [FromQuery] string lang = "es", 
        CancellationToken cancellationToken = default)
    {
        if (week < 1 || week > 52)
            return BadRequest(new { message = "El número de semana debe estar comprendido entre 1 y 52." });

        var result = await _varietyService.GetVarietiesByHarvestWeekAsync(week, hemisphere, lang, cancellationToken);
        return Ok(result);
    }

    /// <summary>
    /// Registra una nueva variedad comercial con sus parámetros agronómicos y ventanas de cosecha (Requiere rol Admin).
    /// </summary>
    [HttpPost]
    [Authorize(Roles = "Admin")]
    public async Task<ActionResult<VarietyResponseDto>> Create(
        [FromBody] CreateVarietyRequestDto request, 
        CancellationToken cancellationToken = default)
    {
        try
        {
            var created = await _varietyService.CreateVarietyAsync(request, cancellationToken);
            return CreatedAtAction(nameof(GetById), new { id = created.Id }, created);
        }
        catch (KeyNotFoundException ex)
        {
            return NotFound(new { message = ex.Message });
        }
    }

    /// <summary>
    /// Actualiza la ficha técnica o ventanas de cosecha de una variedad (Requiere rol Admin).
    /// </summary>
    [HttpPut("{id:int}")]
    [Authorize(Roles = "Admin")]
    public async Task<ActionResult<VarietyResponseDto>> Update(
        int id, 
        [FromBody] UpdateVarietyRequestDto request, 
        CancellationToken cancellationToken = default)
    {
        var updated = await _varietyService.UpdateVarietyAsync(id, request, cancellationToken);
        if (updated == null)
            return NotFound(new { message = $"No se encontró la variedad con ID {id}." });

        return Ok(updated);
    }

    [HttpPut("{id:int}/image")]
    [Authorize(Roles = "Admin")]
    public async Task<IActionResult> UpdateImage(
        int id, [FromBody] UpdateImageRequest request, CancellationToken cancellationToken = default)
    {
        var updated = await _varietyService.UpdateImageUrlAsync(id, request.ImageUrl!.Trim(), cancellationToken);
        return updated ? NoContent() : NotFound();
    }

    /// <summary>
    /// Elimina una variedad del catálogo (Requiere rol Admin).
    /// </summary>
    [HttpDelete("{id:int}")]
    [Authorize(Roles = "Admin")]
    public async Task<IActionResult> Delete(int id, CancellationToken cancellationToken = default)
    {
        var deleted = await _varietyService.DeleteVarietyAsync(id, cancellationToken);
        if (!deleted)
            return NotFound(new { message = $"No se encontró la variedad con ID {id}." });

        return NoContent();
    }
}

