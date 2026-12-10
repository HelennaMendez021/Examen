using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace Solicitudes.Pages
{
    public class IndexModel : PageModel
    {
        public RedirectToPageResult OnGet()
        {
            return RedirectToPage("/Usuario");
        }
    }
}
