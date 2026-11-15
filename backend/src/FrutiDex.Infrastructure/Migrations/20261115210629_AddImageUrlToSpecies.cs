using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace FrutiDex.Infrastructure.Migrations
{
    /// <inheritdoc />
    public partial class AddImageUrlToSpecies : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "ImageUrl",
                table: "Species",
                type: "nvarchar(500)",
                maxLength: 500,
                nullable: true);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "ImageUrl",
                table: "Species");
        }
    }
}
