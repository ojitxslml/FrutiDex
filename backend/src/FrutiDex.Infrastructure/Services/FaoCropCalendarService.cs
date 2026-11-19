using System.Net.Http.Json;
using System.Text.Json;
using FrutiDex.Application.Dtos.External;
using FrutiDex.Application.Interfaces;
using Microsoft.Extensions.Logging;

namespace FrutiDex.Infrastructure.Services;

// Gemini (Google) helped integrate the FAO Crop Calendar API.
public class FaoCropCalendarService : IFaoCropCalendarService
{
    private readonly HttpClient _httpClient;
    private readonly ILogger<FaoCropCalendarService> _logger;
    private static readonly JsonSerializerOptions JsonOptions = new()
    {
        PropertyNameCaseInsensitive = true
    };

    private static readonly string[] MonthNamesSpanish =
    [
        "", "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
        "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"
    ];

    public FaoCropCalendarService(HttpClient httpClient, ILogger<FaoCropCalendarService> logger)
    {
        _httpClient = httpClient;
        _logger = logger;

        if (_httpClient.BaseAddress == null)
        {
            _httpClient.BaseAddress = new Uri("https://api-cropcalendar.apps.fao.org/api/v1/");
        }
        _httpClient.DefaultRequestHeaders.Add("User-Agent", "FrutiDex-Agricultural-Sync/1.0");
        _httpClient.Timeout = TimeSpan.FromSeconds(15);
    }

    public async Task<List<FaoCountryDto>> GetCountriesAsync(CancellationToken cancellationToken = default)
    {
        try
        {
            var response = await _httpClient.GetFromJsonAsync<List<FaoCountryDto>>("countries", JsonOptions, cancellationToken);
            return response ?? new List<FaoCountryDto>();
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error fetching countries from FAO Crop Calendar API");
            return new List<FaoCountryDto>();
        }
    }

    public async Task<List<FaoCropCalendarItemDto>> GetCropCalendarByCountryAsync(string countryCode, CancellationToken cancellationToken = default)
    {
        try
        {
            var code = countryCode.Trim().ToUpperInvariant();
            var response = await _httpClient.GetFromJsonAsync<List<FaoCropCalendarItemDto>>($"countries/{code}/cropCalendar", JsonOptions, cancellationToken);
            return response ?? new List<FaoCropCalendarItemDto>();
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "Error fetching crop calendar for country {CountryCode} from FAO", countryCode);
            return new List<FaoCropCalendarItemDto>();
        }
    }

    public async Task<List<NormalizedHarvestWindowDto>> GetNormalizedFruitHarvestAsync(string countryCode, CancellationToken cancellationToken = default)
    {
        var calendarItems = await GetCropCalendarByCountryAsync(countryCode, cancellationToken);
        var normalizedList = new List<NormalizedHarvestWindowDto>();

        foreach (var item in calendarItems)
        {
            if (item.Crop == null) continue;

            foreach (var session in item.Sessions)
            {
                var startMonth = session.EarlyHarvest?.GetMonth();
                var endMonth = session.LateHarvest?.GetMonth();

                var displayRange = "Todo el año";
                if (startMonth.HasValue && endMonth.HasValue && startMonth.Value >= 1 && startMonth.Value <= 12 && endMonth.Value >= 1 && endMonth.Value <= 12)
                {
                    displayRange = $"{MonthNamesSpanish[startMonth.Value]} a {MonthNamesSpanish[endMonth.Value]}";
                }
                else if (startMonth.HasValue && startMonth.Value >= 1 && startMonth.Value <= 12)
                {
                    displayRange = MonthNamesSpanish[startMonth.Value];
                }

                var notes = session.Comments;
                if (!string.IsNullOrWhiteSpace(session.AdditionalInformation))
                {
                    notes = string.IsNullOrWhiteSpace(notes)
                        ? session.AdditionalInformation
                        : $"{notes}. {session.AdditionalInformation}";
                }

                normalizedList.Add(new NormalizedHarvestWindowDto
                {
                    CountryCode = item.CountryId,
                    CountryName = countryCode.ToUpperInvariant(),
                    CropName = item.Crop.Name,
                    ScientificName = item.Crop.ScientificName,
                    AgroecologicalZone = item.AgroecologicalZone?.Name,
                    StartMonth = startMonth,
                    EndMonth = endMonth,
                    MonthRangeDisplay = displayRange,
                    Notes = notes,
                    ImageUrl = item.Crop.ImageUrl
                });
            }
        }

        return normalizedList;
    }
}

