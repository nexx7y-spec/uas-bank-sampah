// ABSTRACTION: Sampah adalah konsep umum, tidak dibuat objek langsung.
// Aturan hitung nilai diserahkan ke jenis sampah turunannya.
public abstract class Sampah {
    private String namaJenis;
    private double hargaPerKg;

    public Sampah(String namaJenis, double hargaPerKg) {
        this.namaJenis = namaJenis;
        this.hargaPerKg = hargaPerKg;
    }

    public String getNamaJenis() {
        return namaJenis;
    }

    public double getHargaPerKg() {
        return hargaPerKg;
    }

    public void setHargaPerKg(double hargaPerKg) {
        if (hargaPerKg >= 0) {
            this.hargaPerKg = hargaPerKg;
        }
    }

    // Method abstrak: wajib diisi oleh kelas turunan
    public abstract double hitungNilai(double beratKg);

    public void tampilkanInfo() {
        System.out.println(namaJenis + " | Harga: Rp" + hargaPerKg + "/kg");
    }
}