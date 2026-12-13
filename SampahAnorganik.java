// INHERITANCE: mewarisi Sampah
// POLYMORPHISM: hitungNilai() memberi bonus 5% kalau berat minimal 10 kg
public class SampahAnorganik extends Sampah {

    public SampahAnorganik(String namaJenis, double hargaPerKg) {
        super(namaJenis, hargaPerKg);
    }

    @Override
    public double hitungNilai(double beratKg) {
        if (beratKg <= 0) {
            return 0;
        }
        double total = beratKg * getHargaPerKg();
        if (beratKg >= 10) {
            total += total * 0.05;
        }
        return total;
    }
}