// ENCAPSULATION: data nasabah disembunyikan (private) agar tidak diubah sembarangan
public class Nasabah {
    private String nama;
    private String alamat;
    private String telepon;
    private double saldo;

    public Nasabah(String nama, String alamat, String telepon) {
        this.nama = nama;
        this.alamat = alamat;
        this.telepon = telepon;
        this.saldo = 0;
    }

    public String getNama() {
        return nama;
    }

    public String getAlamat() {
        return alamat;
    }

    public String getTelepon() {
        return telepon;
    }

    public double getSaldo() {
        return saldo;
    }

    public void setNama(String nama) {
        if (nama != null && !nama.trim().isEmpty()) {
            this.nama = nama.trim();
        }
    }

    public void setAlamat(String alamat) {
        if (alamat != null && !alamat.trim().isEmpty()) {
            this.alamat = alamat.trim();
        }
    }

    public void setTelepon(String telepon) {
        if (telepon != null && !telepon.trim().isEmpty()) {
            this.telepon = telepon.trim();
        }
    }

    // Saldo hanya boleh bertambah lewat method ini dengan nilai positif
    public void tambahSaldo(double jumlah) {
        if (jumlah > 0) {
            saldo += jumlah;
        }
    }

    public void tampilkanInfo() {
        System.out.println("=== DATA NASABAH ===");
        System.out.println("Nama    : " + nama);
        System.out.println("Alamat  : " + alamat);
        System.out.println("Telepon : " + telepon);
        System.out.println("Saldo   : Rp" + saldo);
    }
}