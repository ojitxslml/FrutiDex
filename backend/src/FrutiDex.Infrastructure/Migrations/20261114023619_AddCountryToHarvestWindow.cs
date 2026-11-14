using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace FrutiDex.Infrastructure.Migrations
{
    /// <inheritdoc />
    public partial class AddCountryToHarvestWindow : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "Country",
                table: "HarvestWindows",
                type: "nvarchar(100)",
                maxLength: 100,
                nullable: false,
                defaultValue: "Chile");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Country",
                table: "HarvestWindows");
        }
    }
}
