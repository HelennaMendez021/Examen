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
        public string? MensajeError { get; set; }

        public async Task OnGetAsync()
        {
            try
            {
                ListaSolicitudes = await _context.Solicitudes
                    .OrderByDescending(s => s.FechaCreacion)
                    .ToListAsync();
            }
            catch (Exception)
            {
                MensajeError = "No se pudieron cargar las solicitudes en este momento. Inténtalo más tarde.";
            }
        }

        public async Task<IActionResult> OnPostAsync(int id, string prioridad, string estado)
        {
            try
            {
                var solicitud = await _context.Solicitudes.FindAsync(id);

                if (solicitud == null)
                {
                    TempData["Error"] = "La solicitud que intentas actualizar ya no existe.";
                    return RedirectToPage();
                }

                solicitud.Prioridad = prioridad;
                if (solicitud.Estado == "Resuelta" && estado != "Resuelta")
                {
                    TempData["Error"] = "No se permite cambiar el estado de una solicitud que ya fue resuelta.";
                    return RedirectToPage();
                }
                solicitud.Estado = estado;
                await _context.SaveChangesAsync();
            }
            catch (Exception)
            {
                TempData["Error"] = "No se pudo actualizar la solicitud. Verifica los datos o inténtalo más tarde.";
            }

            return RedirectToPage();
        }
    }
}