using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Pensieve.Migrations
{
    public partial class AddTimelineCategory : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Private",
                table: "Timelines");

            migrationBuilder.AddColumn<int>(
                name: "Category",
                table: "Timelines",
                type: "int",
                nullable: false,
                defaultValue: 0);
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "Category",
                table: "Timelines");

            migrationBuilder.AddColumn<bool>(
                name: "Private",
                table: "Timelines",
                type: "tinyint(1)",
                nullable: false,
                defaultValue: false);
        }
    }
}
