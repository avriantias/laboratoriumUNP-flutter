import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:laboratorium/blocs/payment/payment_bloc.dart';
import 'package:laboratorium/shared/theme.dart';

class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  @override
  void initState() {
    super.initState();
    context.read<PaymentBloc>().add(FetchPayments());
  }

  void showPaymentModal(BuildContext context, int paymentId) {
    String selectedMethod = "cash";
    File? imageFile;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // ✅ Agar modal menyesuaikan layar penuh
      backgroundColor: Colors.transparent, // ✅ Biar tidak ada background putih
      builder: (BuildContext context) {
        return BlocListener<PaymentBloc, PaymentState>(
          listener: (context, state) {
            if (state is PaymentUpdated) {
              Navigator.pop(context); // ✅ Tutup Modal
              Navigator.pop(context); // ✅ Tutup Dialog Loading
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text("Pembayaran berhasil diperbarui!")),
              );
            } else if (state is PaymentUpdateError) {
              Navigator.pop(context); // ✅ Tutup Dialog Loading
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content:
                        Text("Gagal memperbarui pembayaran: ${state.message}")),
              );
            }
          },
          child: Container(
            width: MediaQuery.of(context).size.width, // ✅ Full width
            decoration: const BoxDecoration(
              color: Colors.white, // ✅ Background modal
              borderRadius: BorderRadius.vertical(
                  top: Radius.circular(16)), // ✅ Border atas
            ),
            padding: EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              top: 16.0,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
            ),
            child: StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Pilih Metode Pembayaran",
                      style: blackTextStyle.copyWith(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    // Dropdown metode pembayaran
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
                        value: selectedMethod,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.fromLTRB(16, 0, 16, 9),
                        ),
                        dropdownColor: greyOpBackgroundColor,
                        style: blackTextStyle,
                        onChanged: (value) {
                          setState(() {
                            selectedMethod = value!;
                          });
                        },
                        items: ["cash", "bank_transfer"].map((method) {
                          return DropdownMenuItem<String>(
                            value: method,
                            child: Text(method.toUpperCase()),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Menampilkan gambar jika sudah dipilih
                    if (imageFile != null)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.file(imageFile!,
                                height: 100), // ✅ Menampilkan gambar
                            const SizedBox(height: 5),
                            Text(
                              "Gambar dipilih: ${imageFile!.path.split('/').last}",
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),

                    // Tombol upload gambar
                    GestureDetector(
                      onTap: () async {
                        final ImagePicker picker = ImagePicker();
                        final XFile? imagePicked =
                            await picker.pickImage(source: ImageSource.gallery);

                        if (imagePicked != null) {
                          setState(() {
                            imageFile = File(imagePicked.path);
                          });
                        }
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
                            Icon(Icons.upload_rounded,
                                color: whiteColor, size: 20),
                            const SizedBox(width: 2),
                            Text("Upload Bukti Pembayaran",
                                style: whiteTextStyle.copyWith(
                                    fontSize: 12, fontWeight: bold)),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Tombol Simpan
                    GestureDetector(
                      onTap: () async {
                        if (selectedMethod.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    "Pilih metode pembayaran terlebih dahulu")),
                          );
                          return;
                        }

                        context.read<PaymentBloc>().add(
                              UpdatePayment(
                                paymentId: paymentId,
                                paymentMethod: selectedMethod,
                                paymentProof: imageFile, // Bisa null
                              ),
                            );

                        // ✅ Tampilkan Loading Dialog
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) {
                            return const Center(
                                child: CircularProgressIndicator());
                          },
                        );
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
                            Icon(Icons.save_as_outlined,
                                color: whiteColor, size: 20),
                            const SizedBox(width: 2),
                            Text("Simpan",
                                style: whiteTextStyle.copyWith(
                                    fontSize: 12, fontWeight: bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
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
          child: Image.asset("assets/logo.png"),
        ),
        leadingWidth: 150,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Riwayat Pembayaran',
                style: blackTextStyle.copyWith(fontSize: 14, fontWeight: bold),
              ),
              const SizedBox(height: 10),
              BlocBuilder<PaymentBloc, PaymentState>(
                builder: (context, state) {
                  if (state is PaymentLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is PaymentLoaded) {
                    if (state.payments.isEmpty) {
                      return const Center(
                          child: Text("Tidak ada riwayat pembayaran"));
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.payments.length,
                      itemBuilder: (context, index) {
                        final payment = state.payments[index];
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'User',
                                          style: blackTextStyle.copyWith(
                                            fontSize: 14,
                                            fontWeight: bold,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.date_range_outlined,
                                                color: blackColor,
                                                size: 19,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                DateFormat(
                                                        'dd MMMM yyyy', 'id_ID')
                                                    .format(payment.createdAt),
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
                                    Column(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: blackColor,
                                          ),
                                          child: Text(
                                            "Rp. ${payment.paymentAmount.toString()}",
                                            textAlign: TextAlign.center,
                                            style: whiteTextStyle.copyWith(
                                              fontSize: 12,
                                              fontWeight: bold,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: payment.paymentStatus ==
                                                    "pending"
                                                ? orangeColor
                                                : blueColor,
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(
                                                payment.paymentStatus ==
                                                        "pending"
                                                    ? Icons
                                                        .pending_actions_outlined
                                                    : Icons.av_timer,
                                                color: whiteColor,
                                                size: 19,
                                              ),
                                              const SizedBox(
                                                width: 2,
                                              ),
                                              Text(
                                                payment.paymentStatus,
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
                                  ],
                                ),
                                Divider(
                                  color: blackColor,
                                  thickness: 1,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Metode Pembayaran',
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: semibold,
                                      ),
                                    ),
                                    Text(
                                      payment.paymentMethod ?? "-",
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: regular,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Kode Pembayaran',
                                      style: blackTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: semibold,
                                      ),
                                    ),
                                    Text(
                                      payment.paymentCode,
                                      style: redTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: regular,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),

                                // Tombol Lanjutkan Pembayaran
                                if (payment.paymentStatus == "pending")
                                  GestureDetector(
                                    onTap: () =>
                                        showPaymentModal(context, payment.id),
                                    child: Container(
                                      height: 40,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: blueColor,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.wallet_outlined,
                                              color: whiteColor, size: 20),
                                          const SizedBox(width: 2),
                                          Text("Lanjutkan Pembayaran",
                                              style: whiteTextStyle.copyWith(
                                                  fontSize: 12,
                                                  fontWeight: bold)),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is PaymentError) {
                    return Center(child: Text("Error: ${state.message}"));
                  }
                  return const Center(child: Text("Tidak ada data pembayaran"));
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
}
