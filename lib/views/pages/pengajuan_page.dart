import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laboratorium/blocs/submission/submission_bloc.dart';
import 'package:laboratorium/models/submission_model.dart';
import 'package:laboratorium/shared/theme.dart';
import 'package:laboratorium/views/pages/tambah_pengajuan_page.dart';

class PengajuanPage extends StatefulWidget {
  const PengajuanPage({super.key});

  @override
  State<PengajuanPage> createState() => _PengajuanPageState();
}

class _PengajuanPageState extends State<PengajuanPage> {
  @override
  void initState() {
    super.initState();
    context.read<SubmissionBloc>().add(FetchSubmissions());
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const TambahPengajuanPage()),
                  );
                },
                child: FittedBox(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: blueColor,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.note_add_outlined,
                          color: whiteColor,
                          size: 19,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "Tambah Pengajuan",
                          style: whiteTextStyle.copyWith(
                            fontSize: 12,
                            fontWeight: bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                'Semua Transaksi',
                style: blackTextStyle.copyWith(
                  fontSize: 14,
                  fontWeight: bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              BlocBuilder<SubmissionBloc, SubmissionState>(
                builder: (context, state) {
                  if (state is SubmissionLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SubmissionLoaded) {
                    return ListView.builder(
                      shrinkWrap: true, // Penting untuk membatasi tinggi
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.submissions.length,
                      itemBuilder: (context, index) {
                        final submission = state.submissions[index];
                        return buildSubmission(submission);
                      },
                    );
                  } else if (state is SubmissionError) {
                    return Center(child: Text(state.message));
                  }
                  return const Center(child: Text("Tidak ada data"));
                },
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSubmission(SubmissionModel submissions) {
    final isExpanded = submissions.isExpanded;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
          padding: const EdgeInsets.all(10),
          child: Column(
            children: submissions.details.map((detail) {
              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Icon(
                              Icons.date_range_outlined,
                              color: blackColor,
                              size: 19,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              submissions.formattedCreatedAt,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: greyOpBackgroundColor,
                        ),
                        child: Text(
                          submissions.category,
                          style: blackTextStyle.copyWith(
                            fontSize: 12,
                            fontWeight: bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    color: blackColor,
                    thickness: 1,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Icon(
                          Icons.maps_home_work_outlined,
                          color: blackColor,
                          size: 19,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "Instansi : ${submissions.instansi ?? "-"}",
                          style: blackTextStyle.copyWith(
                            fontSize: 12,
                            fontWeight: semibold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Column(
                              children: submissions.details.map((detail) {
                                return Text(
                                  detail.parameter.name,
                                  style: blackTextStyle.copyWith(
                                    fontSize: 12,
                                    fontWeight: semibold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  softWrap: true,
                                );
                              }).toList(),
                            ),
                            const SizedBox(
                              height: 3,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.dashboard_customize_outlined,
                                    color: blackColor,
                                    size: 19,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    detail.jenisBahanSampel,
                                    style: blackTextStyle.copyWith(
                                      fontSize: 12,
                                      fontWeight: semibold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.fact_check_outlined,
                                    color: blackColor,
                                    size: 19,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "Kondisi : ${detail.kondisiSampel}",
                                    style: blackTextStyle.copyWith(
                                      fontSize: 12,
                                      fontWeight: semibold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.format_list_numbered_rounded,
                                    color: blackColor,
                                    size: 19,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "Jumlah : ${detail.jumlahSampel} Sample",
                                    style: blackTextStyle.copyWith(
                                      fontSize: 12,
                                      fontWeight: semibold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: orangeColor,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.pending_actions_outlined,
                              color: whiteColor,
                              size: 19,
                            ),
                            const SizedBox(
                              width: 2,
                            ),
                            Text(
                              detail.status,
                              style: whiteTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    color: blackColor,
                    thickness: 1,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  if (isExpanded)
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Icon(
                                Icons.list_alt_outlined,
                                color: blackColor,
                                size: 19,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "Informasi Proyek :",
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: semibold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Kategori',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              submissions.category,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Jenis Bahan Sample',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              detail.jenisBahanSampel,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Divider(
                          color: blackColor,
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Icon(
                                Icons.person_2_outlined,
                                color: blackColor,
                                size: 19,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "Penanggung Jawab :",
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: semibold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Nama',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              submissions.user!.name,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Email',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              submissions.user!.email,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'No. Hp',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              submissions.phone,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Divider(
                          color: blackColor,
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                color: blackColor,
                                size: 19,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "Informasi Instansi :",
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: semibold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Nama Instansi',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              submissions.instansi ?? "-",
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Email',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              submissions.user!.email,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Telepon',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              submissions.phone,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Alamat',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            const SizedBox(
                              width: 40,
                            ),
                            Flexible(
                              child: Text(
                                submissions.address,
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: regular,
                                ),
                                maxLines: 10,
                                softWrap: true,
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Divider(
                          color: blackColor,
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Icon(
                                Icons.perm_data_setting_outlined,
                                color: blackColor,
                                size: 19,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "Informasi Teknis :",
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: semibold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Parameter',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            const SizedBox(
                              width: 40,
                            ),
                            Flexible(
                              child: Text(
                                detail.parameter.name,
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: regular,
                                ),
                                maxLines: 10,
                                softWrap: true,
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Jenis Bahan Sample',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              detail.jenisBahanSampel,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Kondisi Sampel',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              detail.kondisiSampel,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Jumlah Sampel',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              detail.jumlahSampel.toString(),
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Aktivitas',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              detail.activity,
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Divider(
                          color: blackColor,
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Icon(
                                Icons.document_scanner_outlined,
                                color: blackColor,
                                size: 19,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "Informasi Surat :",
                                style: blackTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: semibold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'No. Surat',
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: semibold,
                              ),
                            ),
                            Text(
                              submissions.noSurat ?? "-",
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                fontWeight: regular,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Divider(
                          color: blackColor,
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                      ],
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const SizedBox(
                        width: 8,
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            submissions.isExpanded =
                                !isExpanded; // Toggle isExpanded saat tombol diklik
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: isExpanded ? redColor : skyBlueColor,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                  isExpanded
                                      ? Icons.visibility_off_outlined
                                      : Icons.remove_red_eye_outlined,
                                  color: Colors.white,
                                  size: 19),
                              const SizedBox(width: 2),
                              Text(
                                isExpanded ? 'Tutup' : 'Detail',
                                style: whiteTextStyle.copyWith(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              );
            }).toList(),
          )),
    );
  }
}
