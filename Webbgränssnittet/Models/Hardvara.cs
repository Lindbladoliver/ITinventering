namespace ITinventeringgränssnitt.Models;

public class Hardvara
{
    public int HardvaraID { get; set; }

    public int DatorID { get; set; }

    public string Komponent { get; set; } = string.Empty;

    public string? Tillverkare { get; set; }

    public string? Modell { get; set; }

    public Dator? Dator { get; set; }
}