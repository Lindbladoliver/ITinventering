namespace ITinventeringgränssnitt.Models;

public class Dator
{
    public int DatorID { get; set; }

    public string Datornamn { get; set; } = string.Empty;

    public string Serienummer { get; set; } = string.Empty;

    public int? AnvandarID { get; set; }

    public int? OSID { get; set; }

    public Anvandare? Anvandare { get; set; }

    public Operativsystem? Operativsystem { get; set; }

    public ICollection<Hardvara> Hardvara { get; set; } = new List<Hardvara>();
}