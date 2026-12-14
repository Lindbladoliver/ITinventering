namespace ITinventeringgränssnitt.Models;

public class Anvandare
{
    public int AnvandarID { get; set; }

    public string Namn { get; set; } = string.Empty;

    public string? Avdelning { get; set; }
}