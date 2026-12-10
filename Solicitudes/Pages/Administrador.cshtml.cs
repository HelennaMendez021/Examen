using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.EntityFrameworkCore;
using Solicitudes.Data;
using Solicitudes.Models;

namespace Solicitudes.Pages
{
    public class AdministradorModel : PageModel
    {
        private readonly AppDbContext _context;

        public AdministradorModel(AppDbContext context)
        {
            _context = context;
        }

        public List<Solicitud> ListaSolicitudes { get; set; } = new();

        public async Task OnGetAsync()
        {
            ListaSolicitudes = await _context.Solicitudes
                .OrderByDescending(s => s.FechaCreacion)
                .ToListAsync();
        }

        public async Task<IActionResult> OnPostAsync(int id, string prioridad, string estado)
        {
            var solicitud = await _context.Solicitudes.FindAsync(id);

            if (solicitud != null)
            {
                solicitud.Prioridad = prioridad;
                solicitud.Estado = estado;
                await _context.SaveChangesAsync();
            }

            return RedirectToPage();
        }
    }
}