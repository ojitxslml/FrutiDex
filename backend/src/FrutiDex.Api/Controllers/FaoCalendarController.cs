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

    [HttpGet("countries")]
    [ProducesResponseType(typeof(List<FaoCountryDto>), StatusCodes.Status200OK)]
    public async Task<IActionResult> GetCountries(CancellationToken cancellationToken)
    {
        var countries = await _faoService.GetCountriesAsync(cancellationToken);
        return Ok(countries);
    }

    [HttpGet("calendar/{countryCode}")]
    [ProducesResponseType(typeof(List<FaoCropCalendarItemDto>), StatusCodes.Status200OK)]
    public async Task<IActionResult> GetCropCalendar(string countryCode, CancellationToken cancellationToken)
    {
        var calendar = await _faoService.GetCropCalendarByCountryAsync(countryCode, cancellationToken);
        return Ok(calendar);
    }

    [HttpGet("harvest-windows/{countryCode}")]
    [ProducesResponseType(typeof(List<NormalizedHarvestWindowDto>), StatusCodes.Status200OK)]
    public async Task<IActionResult> GetNormalizedHarvestWindows(string countryCode, CancellationToken cancellationToken)
    {
        var windows = await _faoService.GetNormalizedFruitHarvestAsync(countryCode, cancellationToken);
        return Ok(windows);
    }
}
