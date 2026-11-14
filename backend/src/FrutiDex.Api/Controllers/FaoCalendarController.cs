using FrutiDex.Application.Dtos.External;
using FrutiDex.Application.Interfaces;
using Microsoft.AspNetCore.Mvc;

namespace FrutiDex.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class FaoCalendarController : ControllerBase
{
    private readonly IFaoCropCalendarService _faoService;

    public FaoCalendarController(IFaoCropCalendarService faoService)
    {
        _faoService = faoService;
    }

    /// <summary>
    /// Obtiene la lista de países soportados por el calendario de cultivos de la FAO (ONU).
    /// </summary>
    [HttpGet("countries")]
    [ProducesResponseType(typeof(List<FaoCountryDto>), StatusCodes.Status200OK)]
    public async Task<IActionResult> GetCountries(CancellationToken cancellationToken)
    {
        var countries = await _faoService.GetCountriesAsync(cancellationToken);
        return Ok(countries);
    }

    /// <summary>
    /// Obtiene el calendario de siembra y cosecha de cultivos oficiales de la FAO para un país (código ISO, ej. CL, PE, ES).
    /// </summary>
    [HttpGet("calendar/{countryCode}")]
    [ProducesResponseType(typeof(List<FaoCropCalendarItemDto>), StatusCodes.Status200OK)]
    public async Task<IActionResult> GetCropCalendar(string countryCode, CancellationToken cancellationToken)
    {
        var calendar = await _faoService.GetCropCalendarByCountryAsync(countryCode, cancellationToken);
        return Ok(calendar);
    }

    /// <summary>
    /// Obtiene ventanas de cosecha normalizadas y formateadas en español a partir de los datos oficiales de la FAO.
    /// </summary>
    [HttpGet("harvest-windows/{countryCode}")]
    [ProducesResponseType(typeof(List<NormalizedHarvestWindowDto>), StatusCodes.Status200OK)]
    public async Task<IActionResult> GetNormalizedHarvestWindows(string countryCode, CancellationToken cancellationToken)
    {
        var windows = await _faoService.GetNormalizedFruitHarvestAsync(countryCode, cancellationToken);
        return Ok(windows);
    }
}

