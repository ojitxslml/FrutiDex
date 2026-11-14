using System.Text.Json.Serialization;

namespace FrutiDex.Application.Dtos.External;

public class FaoCountryDto
{
    [JsonPropertyName("id")]
    public string Id { get; set; } = string.Empty;

    [JsonPropertyName("name")]
    public string Name { get; set; } = string.Empty;
}

public class FaoCropDto
{
    [JsonPropertyName("id")]
    public string Id { get; set; } = string.Empty;

    [JsonPropertyName("name")]
    public string Name { get; set; } = string.Empty;

    [JsonPropertyName("crop_scientific_name")]
    public string? ScientificName { get; set; }

    [JsonPropertyName("crop_family")]
    public string? Family { get; set; }

    [JsonPropertyName("link_image")]
    public string? ImageUrl { get; set; }
}

public class FaoAezDto
{
    [JsonPropertyName("id")]
    public string Id { get; set; } = string.Empty;

    [JsonPropertyName("name")]
    public string Name { get; set; } = string.Empty;
}

public class FaoDatePointDto
{
    [JsonPropertyName("day")]
    public object? Day { get; set; }

    [JsonPropertyName("month")]
    public object? Month { get; set; }

    public int? GetMonth()
    {
        if (Month == null) return null;
        if (Month is int m) return m;
        if (Month is System.Text.Json.JsonElement el && el.ValueKind == System.Text.Json.JsonValueKind.Number) return el.GetInt32();
        if (int.TryParse(Month.ToString(), out var parsed)) return parsed;
        return null;
    }
}

public class FaoSessionDto
{
    [JsonPropertyName("all_year")]
    public string? AllYear { get; set; }

    [JsonPropertyName("early_harvest")]
    public FaoDatePointDto? EarlyHarvest { get; set; }

    [JsonPropertyName("late_harvest")]
    public FaoDatePointDto? LateHarvest { get; set; }

    [JsonPropertyName("comments")]
    public string? Comments { get; set; }

    [JsonPropertyName("additional_information")]
    public string? AdditionalInformation { get; set; }
}

public class FaoCropCalendarItemDto
{
    [JsonPropertyName("id_country")]
    public string CountryId { get; set; } = string.Empty;

    [JsonPropertyName("lastUpdated")]
    public string? LastUpdated { get; set; }

    [JsonPropertyName("crop")]
    public FaoCropDto? Crop { get; set; }

    [JsonPropertyName("aez")]
    public FaoAezDto? AgroecologicalZone { get; set; }

    [JsonPropertyName("sessions")]
    public List<FaoSessionDto> Sessions { get; set; } = new();
}

public class NormalizedHarvestWindowDto
{
    public string CountryCode { get; set; } = string.Empty;
    public string CountryName { get; set; } = string.Empty;
    public string CropName { get; set; } = string.Empty;
    public string? ScientificName { get; set; }
    public string? AgroecologicalZone { get; set; }
    public int? StartMonth { get; set; }
    public int? EndMonth { get; set; }
    public string MonthRangeDisplay { get; set; } = string.Empty;
    public string? Notes { get; set; }
    public string? ImageUrl { get; set; }
}

