using FrutiDex.Application.Dtos.External;

namespace FrutiDex.Application.Interfaces;

public interface IFaoCropCalendarService
{
    Task<List<FaoCountryDto>> GetCountriesAsync(CancellationToken cancellationToken = default);
    Task<List<FaoCropCalendarItemDto>> GetCropCalendarByCountryAsync(string countryCode, CancellationToken cancellationToken = default);
    Task<List<NormalizedHarvestWindowDto>> GetNormalizedFruitHarvestAsync(string countryCode, CancellationToken cancellationToken = default);
}

