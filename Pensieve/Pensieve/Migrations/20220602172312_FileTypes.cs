using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace Pensieve.Migrations
{
    public partial class FileTypes : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.InsertData(
                table: "FileTypes",
                columns: new[] { "Id", "Title" },
                values: new object[] { 1, "Picture" });

            migrationBuilder.InsertData(
                table: "EnabledExtensions",
                columns: new[] { "Id", "FileTypeId", "MimeType" },
                values: new object[] { 1, 1, "image/png" });

            migrationBuilder.InsertData(
                table: "EnabledExtensions",
                columns: new[] { "Id", "FileTypeId", "MimeType" },
                values: new object[] { 2, 1, "image/jpeg" });

            migrationBuilder.InsertData(
                table: "EnabledExtensions",
                columns: new[] { "Id", "FileTypeId", "MimeType" },
                values: new object[] { 3, 1, "image/gif" });
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DeleteData(
                table: "EnabledExtensions",
                keyColumn: "Id",
                keyValue: 1);

            migrationBuilder.DeleteData(
                table: "EnabledExtensions",
                keyColumn: "Id",
                keyValue: 2);

            migrationBuilder.DeleteData(
                table: "EnabledExtensions",
                keyColumn: "Id",
                keyValue: 3);

            migrationBuilder.DeleteData(
                table: "FileTypes",
                keyColumn: "Id",
                keyValue: 1);
        }
    }
}
