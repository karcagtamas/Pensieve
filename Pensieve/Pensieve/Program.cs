using AutoMapper;
using KarcagS.Common.Middlewares;
using KarcagS.Common.Tools;
using KarcagS.Common.Tools.HttpInterceptor;
using KarcagS.Common.Tools.Services;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi.Models;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities;
using Pensieve.Logic.Configurations;
using Pensieve.Logic.Mappers;
using Pensieve.Logic.Services.Auth;
using Pensieve.Logic.Services.Auth.Interfaces;
using Pensieve.Logic.Services;
using Pensieve.Logic.Services.Interfaces;
using Pensieve.Middlewares;
using System.Text;
using Pensieve.FileDataAccess.Configurations;
using Pensieve.Logic.Services.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;
using Pensieve.Logic.Mappers.MemoryMaker;
using Pensieve.VideoMaker.Services.Interfaces;
using Pensieve.VideoMaker.Services;
using FFMediaToolkit;
using Pensieve.Logic.Services.Film.Interfaces;
using Pensieve.Logic.Services.Film;
using Pensieve.Logic.Mappers.Film;
using KarcagS.Common.Tools.Mongo;
using KarcagS.Common.Tools.HttpInterceptor.Converters;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddLogging();
builder.Services.AddHttpLogging(opt => { });

// Config
builder.Services.Configure<JWTConfiguration>(builder.Configuration.GetSection("Jwt"));
builder.Services.Configure<UtilsSettings>(builder.Configuration.GetSection("Utils"));

// Add Mongo
builder.AddMongo<CollectionConfiguration>((conf) => conf.GetSection("Mongo"));

// Add services to the container.
builder.Services.AddSingleton<IHttpContextAccessor, HttpContextAccessor>();
builder.Services.AddScoped<IUtilsService<string>, UtilsService<DatabaseContext, string>>();
builder.Services.AddScoped<ILoggerService, LoggerService<string>>();
builder.Services.AddScoped<ITokenService, TokenService>();
builder.Services.AddScoped<IAuthService, AuthService>();
builder.Services.AddScoped<IUserService, UserService>();

builder.Services.AddScoped<IFileService, FileService>();
builder.Services.AddScoped<IMemoryService, MemoryService>();
builder.Services.AddScoped<IMemoryCategoryService, MemoryCategoryService>();
builder.Services.AddScoped<IFileTypeService, FileTypeService>();
builder.Services.AddScoped<IFilmService, FilmService>();
builder.Services.AddScoped<ITimelineService, TimelineService>();

builder.Services.AddScoped<IVideoService, VideoService>();

// Mandatory for HTTP Interceptor
builder.Services.AddErrorConverter((conf) => { });

// Add AutoMapper
var mapperConfig = new MapperConfiguration(conf =>
{
    conf.AddProfile<UserMapper>();
    conf.AddProfile<MemoryMapper>();
    conf.AddProfile<FilmMapper>();
    conf.AddProfile<TimelineMapper>();
});
builder.Services.AddSingleton(mapperConfig.CreateMapper());

// Cors
builder.Services.AddCors(opt =>
{
    opt.AddPolicy("Policy", cb =>
    {
        cb.AllowAnyHeader()
            .AllowAnyMethod()
            .AllowAnyOrigin()
            .SetIsOriginAllowed(origin => true);
    });
});

// Add EF Core
var connString = builder.Configuration.GetConnectionString("Default");
builder.Services.AddDbContextPool<DatabaseContext>(opt =>
    opt.UseLazyLoadingProxies()
        .UseMySql(connString, ServerVersion.AutoDetect(connString), b => b.MigrationsAssembly("Pensieve")));

// Add Identity
builder.Services.AddIdentity<User, Role>(options =>
    {
        options.Password.RequiredLength = 8;
        options.Password.RequireNonAlphanumeric = true;
        options.Password.RequireUppercase = true;
        options.Lockout.DefaultLockoutTimeSpan = TimeSpan.FromMinutes(1d);
        options.Lockout.MaxFailedAccessAttempts = 5;
    })
    .AddRoles<Role>()
    .AddEntityFrameworkStores<DatabaseContext>()
    .AddDefaultTokenProviders();

builder.Services.AddModelValidatedControllers();

// Auth
builder.Services
    .AddAuthorization()
    .AddAuthentication(options =>
    {
        options.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme;
        options.DefaultScheme = JwtBearerDefaults.AuthenticationScheme;
        options.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme;
    })
    .AddJwtBearer(options =>
    {
        options.RequireHttpsMetadata = false;
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = false,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = builder.Configuration["Jwt:Issuer"],
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(builder.Configuration["Jwt:Key"]))
        };
    });

builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(conf =>
{
    conf.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
    {
        Description = "JWT containing userid claim",
        Name = "Authorization",
        In = ParameterLocation.Header,
        Type = SecuritySchemeType.ApiKey,
    });

    conf.AddSecurityRequirement(new OpenApiSecurityRequirement
    {
        {
            new OpenApiSecurityScheme
            {
                Reference = new OpenApiReference
                {
                    Id = "Bearer",
                    Type = ReferenceType.SecurityScheme
                },
                UnresolvedReference = true
            },
            new List<string>()
        }
    });
});

FFmpegLoader.FFmpegPath = "./ffmpeg/x86_64/";

var app = builder.Build();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpInterceptor(opt =>
{
    opt.OnlyApi = true;
    opt.IgnoredPaths = new List<string>
    {
        @"\/api\/Memory\/Mongo\/File\/[a-z0-9A-Z]*\/Content",
        @"\/api\/Film\/Content",
        @"\/api\/Film\/Mongo\/[a-z0-9A-Z]*\/Content"
    };
});

if (bool.TrueString.Equals(builder.Configuration["HttpsRedirect"]))
{
    app.UseHttpsRedirection();
}

app.UseCors("Policy");

app.UseAuthentication();

app.UseAuthorization();

app.MapControllers();

if (app.Environment.IsDevelopment() || bool.TrueString.Equals(builder.Configuration["Migration"]))
{
    app.Migrate<DatabaseContext>();
}

app.SeedRoles();

app.Run();
