// Kelas bantu sederhana untuk menyimpan info jenis sampah dari tabel tbl_jenis_sampah
public class JenisSampah {
    private int idJenis;
    private String namaJenis;
    private String kategori; // "Organik" atau "Anorganik"
    private double hargaPerKg;

    public JenisSampah(int idJenis, String namaJenis, String kategori, double hargaPerKg) {
        this.idJenis = idJenis;
        this.namaJenis = namaJenis;
        this.kategori = kategori;
        this.hargaPerKg = hargaPerKg;
    }

    public int getIdJenis() {
        return idJenis;
    }

    public String getNamaJenis() {
        return namaJenis;
    }

    public String getKategori() {
        return kategori;
    }

    public double getHargaPerKg() {
        return hargaPerKg;
    }

    // Mengubah data jenis sampah menjadi objek Sampah (Organik / Anorganik)
    public Sampah keObjekSampah() {
        if ("Anorganik".equalsIgnoreCase(kategori)) {
            return new SampahAnorganik(namaJenis, hargaPerKg);
        }
        return new SampahOrganik(namaJenis, hargaPerKg);
    }
}