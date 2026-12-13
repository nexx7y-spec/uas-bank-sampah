// Kelas penghubung sederhana antara Nasabah dan objek Sampah saat setor sampah
public class ProsesSetoran {

    public double setor(Nasabah nasabah, Sampah sampah, double beratKg) {
        double nilaiSetoran = sampah.hitungNilai(beratKg);
        nasabah.tambahSaldo(nilaiSetoran);
        return nilaiSetoran;
    }
}