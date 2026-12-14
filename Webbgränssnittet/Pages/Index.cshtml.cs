using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.EntityFrameworkCore;
using ITinventeringgränssnitt.Data;
using ITinventeringgränssnitt.Models;

namespace ITinventeringgränssnitt.Pages
{
    public class IndexModel : PageModel
    {
        private readonly InventeringContext _context;

        public IndexModel(InventeringContext context)
        {
            _context = context;
        }

        public List<Dator> Datorer { get; set; } = new();

        [BindProperty(SupportsGet = true)]
        public string? Sokning { get; set; }

        public async Task OnGetAsync()
        {
            var query = _context.Datorer
                .Include(d => d.Anvandare)
                .Include(d => d.Operativsystem)
                .Include(d => d.Hardvara)
                .AsQueryable();

            if (!string.IsNullOrWhiteSpace(Sokning))
            {
                query = query.Where(d =>
                    d.Datornamn.Contains(Sokning) ||
                    d.Serienummer.Contains(Sokning) ||
                    (d.Anvandare != null &&
                    (d.Anvandare.Namn.Contains(Sokning) ||
                    (d.Anvandare.Avdelning != null &&
                    d.Anvandare.Avdelning.Contains(Sokning)))));
            }

            Datorer = await query.ToListAsync();
        }
    }
}