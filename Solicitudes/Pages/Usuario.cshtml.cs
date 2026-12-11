using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Solicitudes.Data;
using Solicitudes.Models;

namespace Solicitudes.Pages
{
    public class UsuarioModel : PageModel
    {
        private readonly AppDbContext _context;

        public UsuarioModel(AppDbContext context)
        {
            _context = context;
        }

        [BindProperty]
        public Solicitud Solicitud { get; set; } = new();

        public void OnGet()
        {
        }

        public async Task<IActionResult> OnPostAsync()
        {
            if (!ModelState.IsValid)
            {
                return Page();
            }

            // Valores forzados desde el servidor
            Solicitud.Estado = "Nueva";
            Solicitud.FechaCreacion = DateTime.Now;

            try
            {
                _context.Solicitudes.Add(Solicitud);
                await _context.SaveChangesAsync();

                TempData["Mensaje"] = "Tu solicitud fue enviada correctamente.";
                return RedirectToPage();
            }
            catch (Exception)
            {
                ModelState.AddModelError(string.Empty, "No se pudo registrar tu solicitud en este momento. Inténtalo de nuevo más tarde.");
                return Page();
            }
        }
    }
}