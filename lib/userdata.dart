class UserData {
  String nama;
  int nim;
  int umur;
  String email;
  String alamat;

  UserData(this.nama, this.nim, this.umur, this.email, this.alamat);

  Map<String, dynamic> toJson() {
    return {
      "nama": nama,
      "nim": nim,
      "umur": umur,
      "email": email,
      "alamat": alamat,
    };
  }
}
