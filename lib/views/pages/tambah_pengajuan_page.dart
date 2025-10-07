import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:laboratorium/blocs/location/location_bloc.dart';
import 'package:laboratorium/blocs/parameter/parameter_bloc.dart';
import 'package:laboratorium/blocs/pengajuan/pengajuan_bloc.dart';
import 'package:laboratorium/models/city_model.dart';
import 'package:laboratorium/models/district_model.dart';
import 'package:laboratorium/models/parameter_model.dart';
import 'package:laboratorium/models/province_model.dart';
import 'package:laboratorium/shared/theme.dart';
import 'package:laboratorium/views/pages/bottom_navigation_page.dart';
import 'package:laboratorium/views/widget/forms.dart';

class TambahPengajuanPage extends StatefulWidget {
  const TambahPengajuanPage({super.key});

  @override
  State<TambahPengajuanPage> createState() => _TambahPengajuanPageState();
}

class _TambahPengajuanPageState extends State<TambahPengajuanPage> {
  //kategori pengajuan
  String? _selectedKategori;
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _noWhatsappController = TextEditingController();
  final TextEditingController _noSuratController = TextEditingController();

  //data wilayah
  final TextEditingController _alamatController = TextEditingController();

  String? selectedProvinceId;
  String? selectedCityId;
  String? selectedDistrictId;

  //data pengujian
  // Data dummy untuk dropdown parameter uji
  // List<String> parameterUjiList = ['Kadar Air', 'Kadar Abu', 'Zat Terbang'];

  // List untuk menampung data pengujian
  List<Map<String, dynamic>> dataPengujianList = [];

  @override
  void initState() {
    super.initState();
    context.read<LocationBloc>().add(FetchProvinces());
    context.read<ParameterBloc>().add(FetchParameter());
    // Inisialisasi data pengujian pertama
    dataPengujianList.add({
      'parameterUji': null,
      'bahanSample': '',
      'jumlahSample': '',
      'kondisiSample': '',
      'aktivitas': '',
      'biayaPengujian': 0,
    });
  }

  void addPengujian() {
    setState(() {
      dataPengujianList.add({
        'parameterUji': null,
        'bahanSample': '',
        'jumlahSample': '',
        'kondisiSample': '',
        'aktivitas': '',
        'biayaPengujian': 0,
      });
    });
  }

  void removePengujian(int index) {
    setState(() {
      dataPengujianList.removeAt(index);
    });
  }

  // Tambahkan di dalam _TambahPengajuanPageState
  int totalBiayaPengujian = 0; // Inisialisasi nilai awal

  void updateBiayaPengujian() {
    setState(() {
      totalBiayaPengujian = 0;

      for (var item in dataPengujianList) {
        final selectedParameter = item['parameterUji'];
        final jumlahSampel = int.tryParse(item['jumlahSample'].toString()) ?? 1;

        // Debugging
        // Debugging

        if (selectedParameter is Parameter) {
          totalBiayaPengujian += selectedParameter.harga * jumlahSampel;
        } else {}
      }
    });
  }

  //status pengujian
  String pengembalianSampelSisa = "Tidak"; // Default value
  String pengembalianSampelHasil = "Tidak"; // Default value

  //image picker
  File? selectedFile;

  Future<void> getImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? imagePicked =
          await picker.pickImage(source: ImageSource.gallery);

      if (imagePicked != null) {
        setState(() {
          selectedFile = File(imagePicked.path);
        });
      } else {}
      // ignore: empty_catches
    } catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBackgroundColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0.0,
        backgroundColor: lightBackgroundColor,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10, top: 0, bottom: 20),
          child: Image.asset(
            "assets/logo.png",
          ),
        ),
        leadingWidth: 150,
      ),
      body: BlocListener<PengajuanBloc, PengajuanState>(
        listener: (context, state) {
          if (state is PengajuanLoading) {
            // Tampilkan loading
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const AlertDialog(
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 10),
                    Text("Mengirim pengajuan..."),
                  ],
                ),
              ),
            );
          } else if (state is PengajuanSuccess) {
            // Tutup dialog loading
            Navigator.pop(context);

            // Tampilkan notifikasi sukses
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Pengajuan berhasil!")),
            );

            // Arahkan ke halaman Pengajuan setelah berhasil
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => const BottomnavigationPage()),
            );
          } else if (state is PengajuanFailure) {
            // Tutup dialog loading jika ada error
            Navigator.pop(context);

            // Tampilkan notifikasi error
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text("Gagal mengirim pengajuan: ${state.error}")),
            );
          }
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Form Pengajuan',
                      style: blackTextStyle.copyWith(
                        fontSize: 14,
                        fontWeight: bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context); // Kembali ke halaman sebelumnya
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: greyColor,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.arrow_circle_left_outlined,
                              color: whiteColor,
                              size: 17,
                            ),
                            const SizedBox(
                              width: 2,
                            ),
                            Text(
                              "Kembali",
                              style: whiteTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kategori Pengajuan',
                          style: blackTextStyle.copyWith(
                            fontSize: 12,
                            fontWeight: bold,
                          ),
                        ),
                        Divider(
                          color: blackColor,
                          thickness: 1,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Kategori*",
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: bold,
                              ),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Container(
                              height: 40,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: greyOpBackgroundColor,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: greyColor,
                                  width: 1,
                                ),
                              ),
                              child: DropdownButtonFormField<String>(
                                value: _selectedKategori,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding:
                                      EdgeInsets.fromLTRB(16, 0, 16, 9),
                                ),
                                hint: Text(
                                  "Pilih Kategori",
                                  style: blackTextStyle.copyWith(
                                    fontSize: 12,
                                    fontWeight: regular,
                                  ),
                                ),
                                dropdownColor: greyOpBackgroundColor,
                                style: blackTextStyle,
                                items: ["pribadi", "instansi", "perusahaan"]
                                    .map((kategori) => DropdownMenuItem(
                                          value: kategori,
                                          child: Text(
                                            kategori,
                                            style: blackTextStyle.copyWith(
                                              fontSize: 12,
                                              fontWeight: regular,
                                            ),
                                          ),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    _selectedKategori = value;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Field Nama Instansi / Perusahaan (Hanya untuk Instansi & Perusahaan)
                        if (_selectedKategori == "instansi" ||
                            _selectedKategori == "perusahaan")
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _selectedKategori == "instansi"
                                    ? "Nama Instansi*"
                                    : "Nama Perusahaan*",
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: bold,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              CustomFormField(
                                controller: _namaController,
                                title: _selectedKategori == "instansi"
                                    ? "Nama Instansi"
                                    : "Nama Perusahaan",
                              ),
                            ],
                          ),
                        if (_selectedKategori == "instansi" ||
                            _selectedKategori == "perusahaan")
                          const SizedBox(height: 10),

                        // Field No WhatsApp
                        if (_selectedKategori != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'No. WhatsApp*',
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: bold,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              CustomFormFieldNumber(
                                controller: _noWhatsappController,
                                title: 'No. WhatsApp',
                              ),
                              Text(
                                'Format: Dimulai dengan 628 (contoh: 628123456789). Jangan gunakan awalan +62 atau 0',
                                style: greyTextStyle.copyWith(
                                  fontSize: 10,
                                  fontWeight: medium,
                                ),
                              )
                            ],
                          ),
                        if (_selectedKategori != null)
                          const SizedBox(height: 10),

                        // Field No Surat
                        if (_selectedKategori != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'No. Surat',
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: bold,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              CustomFormFieldNumber(
                                controller: _noSuratController,
                                title: 'No. Surat',
                              ),
                              Text(
                                '(Opsional)',
                                style: greyTextStyle.copyWith(
                                  fontSize: 10,
                                  fontWeight: medium,
                                ),
                              ),
                            ],
                          ),
                        if (_selectedKategori != null)
                          const SizedBox(height: 16),

                        // Field Upload File Surat
                        if (_selectedKategori != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'File Surat',
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: bold,
                                ),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Menampilkan gambar jika sudah dipilih
                                  if (selectedFile != null)
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        children: [
                                          Image.file(selectedFile!,
                                              height:
                                                  100), // ✅ Menampilkan gambar
                                          const SizedBox(height: 5),
                                          Text(
                                            "Gambar dipilih: ${selectedFile!.path.split('/').last}",
                                            style: greyTextStyle.copyWith(
                                              fontSize: 10,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  const SizedBox(height: 10),
                                  GestureDetector(
                                    onTap: getImage,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 3),
                                      height: 30,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: blueColor,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.upload_rounded,
                                            color: whiteColor,
                                            size: 17,
                                          ),
                                          const SizedBox(
                                            width: 2,
                                          ),
                                          Text(
                                            "Pilih Gambar",
                                            style: whiteTextStyle.copyWith(
                                              fontSize: 12,
                                              fontWeight: bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                'File Surat Permohonan (opsional) Max File Size: 1 Mb (png/jpg/pdf)',
                                style: greyTextStyle.copyWith(
                                  fontSize: 10,
                                  fontWeight: medium,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                //data wilayah
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Data Wilayah',
                          style: blackTextStyle.copyWith(
                              fontSize: 12, fontWeight: bold),
                        ),
                        Divider(color: blackColor, thickness: 1),
                        BlocBuilder<LocationBloc, LocationState>(
                          builder: (context, state) {
                            if (state is ProvincesLoading) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Provinsi*",
                                    style: blackTextStyle.copyWith(
                                      fontSize: 12,
                                      fontWeight: bold,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    height: 40,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: greyOpBackgroundColor,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: greyColor,
                                        width: 1,
                                      ),
                                    ),
                                    child: DropdownButtonFormField<String>(
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        contentPadding:
                                            EdgeInsets.fromLTRB(16, 0, 16, 9),
                                      ),
                                      dropdownColor: greyOpBackgroundColor,
                                      style: blackTextStyle,
                                      items: const [],
                                      hint: Text(
                                        "Sedang Memuat...",
                                        style: blackTextStyle.copyWith(
                                          fontSize: 12,
                                        ),
                                      ),
                                      onChanged: null,
                                    ),
                                  ),
                                ],
                              );
                            } else if (state is ProvincesLoaded) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Dropdown Provinsi
                                  Text(
                                    "Provinsi*",
                                    style: blackTextStyle.copyWith(
                                      fontSize: 12,
                                      fontWeight: bold,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Container(
                                    height: 40,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: greyOpBackgroundColor,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: greyColor,
                                        width: 1,
                                      ),
                                    ),
                                    child: DropdownButtonFormField<Province>(
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        contentPadding:
                                            EdgeInsets.fromLTRB(16, 0, 16, 9),
                                      ),
                                      dropdownColor: greyOpBackgroundColor,
                                      style: blackTextStyle,
                                      hint: Text(
                                        state.selectedProvince?.name ??
                                            "Pilih Provinsi",
                                        style: blackTextStyle.copyWith(
                                          fontSize: 12,
                                        ),
                                      ),
                                      value: state.selectedProvince,
                                      items: state.provinces
                                          .map((prov) => DropdownMenuItem(
                                              value: prov,
                                              child: Text(
                                                prov.name,
                                                style: blackTextStyle.copyWith(
                                                  fontSize: 12,
                                                ),
                                              )))
                                          .toList(),
                                      onChanged: (prov) {
                                        setState(() {
                                          selectedProvinceId = prov?.id;
                                          selectedCityId = null;
                                          selectedDistrictId = null;
                                        });
                                        context
                                            .read<LocationBloc>()
                                            .add(SelectProvince(prov!));
                                      },
                                    ),
                                  ),

                                  const SizedBox(height: 16),

                                  // Dropdown Kota
                                  if (state.selectedProvince != null)
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Kabupaten/Kota*",
                                          style: blackTextStyle.copyWith(
                                            fontSize: 12,
                                            fontWeight: bold,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Container(
                                          height: 40,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: greyOpBackgroundColor,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: greyColor,
                                              width: 1,
                                            ),
                                          ),
                                          child: DropdownButtonFormField<City>(
                                            decoration: const InputDecoration(
                                              border: InputBorder.none,
                                              contentPadding:
                                                  EdgeInsets.fromLTRB(
                                                      16, 0, 16, 9),
                                            ),
                                            dropdownColor:
                                                greyOpBackgroundColor,
                                            style: blackTextStyle,
                                            hint: Text(
                                              state.selectedCity?.name ??
                                                  "Pilih Kota",
                                              style: blackTextStyle.copyWith(
                                                fontSize: 12,
                                              ),
                                            ),
                                            value: state.selectedCity,
                                            items: state
                                                .selectedProvince!.cities
                                                .map((city) => DropdownMenuItem(
                                                    value: city,
                                                    child: Text(
                                                      city.name,
                                                      style: blackTextStyle
                                                          .copyWith(
                                                        fontSize: 12,
                                                      ),
                                                    )))
                                                .toList(),
                                            onChanged: (city) {
                                              setState(() {
                                                selectedCityId = city?.id;
                                                selectedDistrictId = null;
                                              });
                                              context
                                                  .read<LocationBloc>()
                                                  .add(SelectCity(city!));
                                            },
                                          ),
                                        ),
                                      ],
                                    ),

                                  const SizedBox(height: 16),

                                  // Dropdown Kecamatan
                                  if (state.selectedCity != null)
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Kecamatan*",
                                          style: blackTextStyle.copyWith(
                                            fontSize: 12,
                                            fontWeight: bold,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Container(
                                          height: 40,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: greyOpBackgroundColor,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: greyColor,
                                              width: 1,
                                            ),
                                          ),
                                          child:
                                              DropdownButtonFormField<District>(
                                            decoration: const InputDecoration(
                                              border: InputBorder.none,
                                              contentPadding:
                                                  EdgeInsets.fromLTRB(
                                                      16, 0, 16, 9),
                                            ),
                                            dropdownColor:
                                                greyOpBackgroundColor,
                                            style: blackTextStyle,
                                            hint: Text(
                                              state.selectedDistrict?.name ??
                                                  "Pilih Kecamatan",
                                              style: blackTextStyle.copyWith(
                                                fontSize: 12,
                                              ),
                                            ),
                                            value: state.selectedDistrict,
                                            items: state.selectedCity!.districts
                                                .map((district) =>
                                                    DropdownMenuItem(
                                                        value: district,
                                                        child: Text(
                                                          district.name,
                                                          style: blackTextStyle
                                                              .copyWith(
                                                            fontSize: 12,
                                                          ),
                                                        )))
                                                .toList(),
                                            onChanged: (district) {
                                              setState(() {
                                                selectedDistrictId =
                                                    district?.id;
                                              });
                                              context.read<LocationBloc>().add(
                                                  SelectDistrict(district!));
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              );
                            } else {
                              return const Text("Terjadi kesalahan");
                            }
                          },
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Alamat Lengkap*',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: bold,
                              ),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            CustomFormField(
                              controller: _alamatController,
                              title: 'Alamat Lengkap',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),
                ListView.builder(
                  shrinkWrap: true, // To prevent scrolling issue inside Column
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dataPengujianList.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: whiteColor,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 1,
                                blurRadius: 1,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Data Pengujian',
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: bold,
                                      ),
                                    ),
                                    if (dataPengujianList.length > 1)
                                      GestureDetector(
                                        onTap: () => removePengujian(index),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: redColor,
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.delete_sweep_outlined,
                                                color: whiteColor,
                                                size: 17,
                                              ),
                                              const SizedBox(
                                                width: 2,
                                              ),
                                              Text(
                                                "Hapus",
                                                style: whiteTextStyle.copyWith(
                                                  fontSize: 12,
                                                  fontWeight: bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                Divider(
                                  color: blackColor,
                                  thickness: 1,
                                ),
                                // Data Pengujian Fields
                                // Dropdown Parameter Uji
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Parameter Uji*",
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Container(
                                      height: 40,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: greyOpBackgroundColor,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: greyColor,
                                          width: 1,
                                        ),
                                      ),
                                      child: BlocBuilder<ParameterBloc,
                                          ParameterState>(
                                        builder: (context, state) {
                                          if (state is ParameterLoading) {
                                            return DropdownButtonFormField<
                                                String>(
                                              decoration: const InputDecoration(
                                                border: InputBorder.none,
                                                contentPadding:
                                                    EdgeInsets.fromLTRB(
                                                        16, 0, 16, 9),
                                              ),
                                              dropdownColor:
                                                  greyOpBackgroundColor,
                                              style: blackTextStyle,
                                              items: const [],
                                              hint: Text(
                                                "Sedang Memuat...",
                                                style: blackTextStyle.copyWith(
                                                  fontSize: 12,
                                                ),
                                              ),
                                              onChanged: null,
                                            );
                                          } else if (state is ParameterError) {
                                            return const Center(
                                                child:
                                                    Text("Gagal memuat data"));
                                          } else if (state is ParameterLoaded) {
                                            return DropdownButtonFormField<
                                                Parameter>(
                                              decoration: const InputDecoration(
                                                border: InputBorder.none,
                                                contentPadding:
                                                    EdgeInsets.fromLTRB(
                                                        16, 0, 16, 9),
                                              ),
                                              dropdownColor:
                                                  greyOpBackgroundColor,
                                              style: blackTextStyle,
                                              value: dataPengujianList[index]
                                                          ['parameterUji']
                                                      is Parameter
                                                  ? dataPengujianList[index]
                                                      ['parameterUji']
                                                  : null, // Pastikan ini menyimpan objek Parameter
                                              hint: Text(
                                                "Pilih Parameter Uji",
                                                style: blackTextStyle.copyWith(
                                                  fontSize: 12,
                                                  fontWeight: regular,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              isExpanded: true,
                                              onChanged: (Parameter? newValue) {
                                                setState(() {
                                                  dataPengujianList[index]
                                                          ['parameterUji'] =
                                                      newValue; // Simpan objek Parameter
                                                  updateBiayaPengujian(); // Perbarui biaya
                                                });
                                              },
                                              items: state.parameter
                                                  .map((parameter) {
                                                return DropdownMenuItem<
                                                    Parameter>(
                                                  value: parameter,
                                                  child: Text(
                                                    parameter.name,
                                                    style:
                                                        blackTextStyle.copyWith(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                regular),
                                                  ),
                                                );
                                              }).toList(),
                                            );
                                          }
                                          return const Center(
                                              child: Text("Tidak ada data"));
                                        },
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                // TextField Bahan Sampel
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Bahan Sampel*",
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: bold,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Container(
                                      height: 40,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: greyOpBackgroundColor,
                                        border: Border.all(
                                            color: greyColor, width: 1),
                                      ),
                                      child: TextField(
                                        obscureText: false,
                                        textInputAction: TextInputAction.next,
                                        autocorrect: false,
                                        style: blackTextStyle.copyWith(
                                            fontSize: 12),
                                        decoration: const InputDecoration(
                                          border: InputBorder
                                              .none, // Menghapus border default TextField
                                          contentPadding:
                                              EdgeInsets.fromLTRB(16, 0, 16, 9),
                                          hintText: 'Bahan Sampel',
                                        ),
                                        onChanged: (value) {
                                          setState(() {
                                            dataPengujianList[index]
                                                ['bahanSample'] = value;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),

                                // TextField Jumlah Sampel
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Jumlah Sampel*",
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Container(
                                      height: 40,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: greyOpBackgroundColor,
                                        border: Border.all(
                                            color: greyColor, width: 1),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          IconButton(
                                            onPressed: () {
                                              setState(() {
                                                int jumlah = int.tryParse(
                                                        dataPengujianList[index]
                                                                ['jumlahSample']
                                                            .toString()) ??
                                                    1;
                                                if (jumlah > 1) {
                                                  dataPengujianList[index]
                                                          ['jumlahSample'] =
                                                      jumlah - 1;
                                                  updateBiayaPengujian(); // Perbarui biaya
                                                }
                                              });
                                            },
                                            icon: const Icon(Icons.remove),
                                          ),
                                          Text(
                                            dataPengujianList[index]
                                                    ['jumlahSample']
                                                .toString(),
                                            style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          IconButton(
                                            onPressed: () {
                                              setState(() {
                                                int jumlah = int.tryParse(
                                                        dataPengujianList[index]
                                                                ['jumlahSample']
                                                            .toString()) ??
                                                    1;
                                                dataPengujianList[index]
                                                        ['jumlahSample'] =
                                                    jumlah + 1;
                                                updateBiayaPengujian(); // Perbarui biaya
                                              });
                                            },
                                            icon: const Icon(Icons.add),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                // TextField Kondisi Sampel
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Kondisi Sampel*",
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: bold,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Container(
                                      height: 40,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: greyOpBackgroundColor,
                                        border: Border.all(
                                            color: greyColor, width: 1),
                                      ),
                                      child: TextField(
                                        obscureText: false,
                                        textInputAction: TextInputAction.next,
                                        autocorrect: false,
                                        style: blackTextStyle.copyWith(
                                            fontSize: 12),
                                        decoration: const InputDecoration(
                                          border: InputBorder
                                              .none, // Menghapus border default TextField
                                          contentPadding:
                                              EdgeInsets.fromLTRB(16, 0, 16, 9),
                                          hintText: 'Kondisi Sampel',
                                        ),
                                        onChanged: (value) {
                                          setState(() {
                                            dataPengujianList[index]
                                                ['kondisiSample'] = value;
                                          });
                                        },
                                      ),
                                    ),
                                    Text(
                                      'Contoh: Baik, Rusak, Kadaluarsa, dll',
                                      style: greyTextStyle.copyWith(
                                        fontSize: 10,
                                        fontWeight: medium,
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),

                                // TextArea Aktivitas
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Aktivitas*",
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: bold,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: greyOpBackgroundColor,
                                        border: Border.all(
                                            color: greyColor, width: 1),
                                      ),
                                      child: TextField(
                                        maxLines: 2,
                                        textInputAction: TextInputAction.next,
                                        autocorrect: false,
                                        style: blackTextStyle.copyWith(
                                            fontSize: 12),
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          contentPadding:
                                              EdgeInsets.fromLTRB(16, 0, 16, 0),
                                          hintText:
                                              'Jelaskan aktivitas pengujian yang diiginkan',
                                        ),
                                        onChanged: (value) {
                                          setState(() {
                                            dataPengujianList[index]
                                                ['aktivitas'] = value;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Divider(
                                  color: blackColor,
                                  thickness: 1,
                                ),

                                // Biaya Pengujian
                                Text(
                                  "Biaya Pengujian: Rp $totalBiayaPengujian",
                                  style: blackTextStyle.copyWith(
                                      fontSize: 12, fontWeight: bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(
                  height: 10,
                ),

                // Floating Action Button to Add Data Pengujian
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: addPengujian,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: blueColor,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.add_circle_outline,
                              color: whiteColor,
                              size: 19,
                            ),
                            const SizedBox(
                              width: 2,
                            ),
                            Text(
                              "Tambah Data Pengujian",
                              style: whiteTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Status Pengujian',
                          style: blackTextStyle.copyWith(
                            fontSize: 12,
                            fontWeight: bold,
                          ),
                        ),
                        Divider(
                          color: blackColor,
                          thickness: 1,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: greyOpBackgroundColor,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: blueColor,
                                size: 19,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Flexible(
                                child: Text(
                                  "Status ini akan berlaku untuk semua sampel yang diajukan",
                                  style: blackTextStyle.copyWith(
                                    fontSize: 12,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),

                        // **Pengembalian Sampel Sisa**
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Pengembalian Sampel Sisa*",
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: bold,
                              ),
                            ),
                            Row(
                              children: [
                                Radio(
                                  activeColor: blueColor,
                                  value: "Ya",
                                  groupValue: pengembalianSampelSisa,
                                  onChanged: (value) {
                                    setState(() {
                                      pengembalianSampelSisa = value.toString();
                                    });
                                  },
                                ),
                                Text(
                                  "Ya",
                                  style: blackTextStyle.copyWith(
                                    fontSize: 12,
                                    fontWeight: bold,
                                  ),
                                ),
                                Radio(
                                  activeColor: blueColor,
                                  value: "Tidak",
                                  groupValue: pengembalianSampelSisa,
                                  onChanged: (value) {
                                    setState(() {
                                      pengembalianSampelSisa = value.toString();
                                    });
                                  },
                                ),
                                Text(
                                  "Tidak",
                                  style: blackTextStyle.copyWith(
                                    fontSize: 12,
                                    fontWeight: bold,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              'Apakah Anda ingin sisa sampel dikembalikan setelah pengujian?',
                              style: greyTextStyle.copyWith(
                                fontSize: 10,
                                fontWeight: medium,
                              ),
                            )
                          ],
                        ),

                        const SizedBox(height: 10),

                        // **Pengembalian Sampel Hasil**
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Pengembalian Sampel Hasil*",
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: bold,
                              ),
                            ),
                            Row(
                              children: [
                                Radio(
                                  activeColor: blueColor,
                                  value: "Ya",
                                  groupValue: pengembalianSampelHasil,
                                  onChanged: (value) {
                                    setState(() {
                                      pengembalianSampelHasil =
                                          value.toString();
                                    });
                                  },
                                ),
                                Text(
                                  "Ya",
                                  style: blackTextStyle.copyWith(
                                    fontSize: 12,
                                    fontWeight: bold,
                                  ),
                                ),
                                Radio(
                                  activeColor: blueColor,
                                  value: "Tidak",
                                  groupValue: pengembalianSampelHasil,
                                  onChanged: (value) {
                                    setState(() {
                                      pengembalianSampelHasil =
                                          value.toString();
                                    });
                                  },
                                ),
                                Text(
                                  "Tidak",
                                  style: blackTextStyle.copyWith(
                                    fontSize: 12,
                                    fontWeight: bold,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              'Apakah Anda ingin sampel hasil pengujian dikembalikan?',
                              style: greyTextStyle.copyWith(
                                fontSize: 10,
                                fontWeight: medium,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                BlocConsumer<PengajuanBloc, PengajuanState>(
                  listener: (context, state) {
                    if (state is PengajuanSuccess) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.message)),
                      );
                    } else if (state is PengajuanFailure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.error)),
                      );
                    }
                  },
                  builder: (context, state) {
                    return GestureDetector(
                      onTap: () {
                        if (selectedFile == null) {
                          return;
                        }

                        final data = {
                          "category": _selectedKategori,
                          "phone": _noWhatsappController.text,
                          "instansi": _namaController.text.isNotEmpty
                              ? _namaController.text
                              : null,
                          "no_surat": _noSuratController.text.isNotEmpty
                              ? _noSuratController.text
                              : null,
                          "file_surat": null,
                          "province_id": selectedProvinceId != null
                              ? int.tryParse(selectedProvinceId!)
                              : null,
                          "city_id": selectedCityId != null
                              ? int.tryParse(selectedCityId!)
                              : null,
                          "district_id": selectedDistrictId != null
                              ? int.tryParse(selectedDistrictId!)
                              : null,
                          "address": _alamatController.text,
                          "details": dataPengujianList.map((item) {
                            return {
                              "parameter_id":
                                  (item["parameterUji"] is Parameter)
                                      ? item["parameterUji"]!.id
                                      : null,
                              "jenis_bahan_sampel": item["bahanSample"],
                              "kondisi_sampel": item["kondisiSample"],
                              "jumlah_sampel": int.tryParse(
                                      item["jumlahSample"].toString()) ??
                                  1,
                              "activity": item["aktivitas"],
                            };
                          }).toList(),
                          "status_pengembalian_sisa":
                              pengembalianSampelSisa == "Ya" ? 1 : 0,
                          "status_pengembalian_hasil":
                              pengembalianSampelHasil == "Ya" ? 1 : 0,
                        };

                        context
                            .read<PengajuanBloc>()
                            .add(SubmitPengajuan(data, selectedFile));
                      },
                      child: Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: blueColor,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.drive_folder_upload_outlined,
                                color: whiteColor, size: 24),
                            const SizedBox(width: 2),
                            Text(
                              "Submit Pengajuan",
                              style: whiteTextStyle.copyWith(
                                  fontSize: 14, fontWeight: bold),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
