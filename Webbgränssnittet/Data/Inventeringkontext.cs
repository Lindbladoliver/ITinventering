using Microsoft.EntityFrameworkCore;
using ITinventeringgränssnitt.Models;

namespace ITinventeringgränssnitt.Data;
public class InventeringContext : DbContext
{
    public InventeringContext(DbContextOptions<InventeringContext> options)
        : base(options)
    {
    }

    public DbSet<Anvandare> Anvandare => Set<Anvandare>();
    public DbSet<Operativsystem> Operativsystem => Set<Operativsystem>();
    public DbSet<Dator> Datorer => Set<Dator>();
    public DbSet<Hardvara> Hardvara => Set<Hardvara>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Anvandare>().ToTable("Anvandare");
        modelBuilder.Entity<Operativsystem>().ToTable("Operativsystem");
        modelBuilder.Entity<Dator>().ToTable("Datorer");
        modelBuilder.Entity<Hardvara>().ToTable("Hardvara");

        // Primärnycklar
        modelBuilder.Entity<Anvandare>().HasKey(a => a.AnvandarID);
        modelBuilder.Entity<Operativsystem>().HasKey(o => o.OSID);
        modelBuilder.Entity<Dator>().HasKey(d => d.DatorID);
        modelBuilder.Entity<Hardvara>().HasKey(h => h.HardvaraID);

        modelBuilder.Entity<Dator>()
            .HasOne(d => d.Anvandare)
            .WithMany()
            .HasForeignKey(d => d.AnvandarID);

        modelBuilder.Entity<Dator>()
            .HasOne(d => d.Operativsystem)
            .WithMany()
            .HasForeignKey(d => d.OSID);

        modelBuilder.Entity<Hardvara>()
            .HasOne(h => h.Dator)
            .WithMany(d => d.Hardvara)
            .HasForeignKey(h => h.DatorID);
    }
}