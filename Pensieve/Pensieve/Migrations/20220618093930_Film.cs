using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Pensieve.Migrations
{
    public partial class Film : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<int>(
                name: "FilmOrder",
                table: "Memories",
                type: "int",
                nullable: true);
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "FilmOrder",
                table: "Memories");
        }
    }
}
