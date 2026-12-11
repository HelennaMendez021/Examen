using Microsoft.EntityFrameworkCore;
using Solicitudes.Models;

namespace Solicitudes.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
        {
        }

        public DbSet<Solicitud> Solicitudes { get; set; }
    }
}