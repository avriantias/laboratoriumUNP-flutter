class PengajuanModel {
  final String? category;
  final String? phone;
  final String? noSurat;
  final String? fileSurat;
  final int? provinceId;
  final int? cityId;
  final int? districtId;
  final String? address;
  final List<PengajuanDetail>? details;
  final bool? statusPengembalianSisa;
  final bool? statusPengembalianHasil;

  PengajuanModel({
    this.category,
    this.phone,
    this.noSurat,
    this.fileSurat,
    this.provinceId,
    this.cityId,
    this.districtId,
    this.address,
    this.details,
    this.statusPengembalianSisa,
    this.statusPengembalianHasil,
  });

  Map<String, dynamic> toJson() {
    return {
      "category": category,
      "phone": phone,
      "no_surat": noSurat,
      "file_surat": fileSurat,
      "province_id": provinceId,
      "city_id": cityId,
      "district_id": districtId,
      "address": address,
      "details": details?.map((e) => e.toJson()).toList(),
      "status_pengembalian_sisa": statusPengembalianSisa,
      "status_pengembalian_hasil": statusPengembalianHasil,
    };
  }
}

class PengajuanDetail {
  final int? parameterId;
  final String? jenisBahanSampel;
  final String? kondisiSampel;
  final int? jumlahSampel;
  final String? activity;

  PengajuanDetail({
    this.parameterId,
    this.jenisBahanSampel,
    this.kondisiSampel,
    this.jumlahSampel,
    this.activity,
  });

  Map<String, dynamic> toJson() {
    return {
      "parameter_id": parameterId,
      "jenis_bahan_sampel": jenisBahanSampel,
      "kondisi_sampel": kondisiSampel,
      "jumlah_sampel": jumlahSampel,
      "activity": activity,
    };
  }
}
