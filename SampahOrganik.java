// INHERITANCE: mewarisi Sampah
// POLYMORPHISM: hitungNilai() dihitung murni berat x harga per kg
public class SampahOrganik extends Sampah {

    public SampahOrganik(String namaJenis, double hargaPerKg) {
        super(namaJenis, hargaPerKg);
    }

    @Override
    public double hitungNilai(double beratKg) {
        if (beratKg <= 0) {
            return 0;
        }
        return beratKg * getHargaPerKg();
    }
}