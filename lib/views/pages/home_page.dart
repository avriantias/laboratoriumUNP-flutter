import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:laboratorium/blocs/home/home_bloc.dart';
import 'package:laboratorium/models/home_model.dart';
import 'package:laboratorium/shared/theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    initializeDateFormatting("id_ID", null);
    context.read<HomeBloc>().add(FetchHomeData());
  }

  final Map<String, String> monthMap = {
    "Semua Bulan": "Semua Bulan",
    "Januari": "01",
    "Februari": "02",
    "Maret": "03",
    "April": "04",
    "Mei": "05",
    "Juni": "06",
    "Juli": "07",
    "Agustus": "08",
    "September": "09",
    "Oktober": "10",
    "November": "11",
    "Desember": "12",
  };

  final List<String> years = [
    "Semua Tahun",
    "2024",
    "2025",
  ];

  String selectedMonth = "Semua Bulan";
  String selectedYear = "Semua Tahun";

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
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeLoaded) {
            return buildHomeContent(state.filteredTransactions);
          } else if (state is HomeError) {
            return Center(child: Text("Error: ${state.message}"));
          }
          return const Center(child: Text("Silakan refresh halaman"));
        },
      ),
    );
  }

  Widget buildHomeContent(List<Transaction> filteredTransactions) {
    final int pendingCount = filteredTransactions.isNotEmpty
        ? filteredTransactions
            .expand((transaction) => transaction.details)
            .where((detail) => detail.status == "pending")
            .length
        : 0;

    final int successCount = filteredTransactions.isNotEmpty
        ? filteredTransactions
            .expand((transaction) => transaction.details)
            .where((detail) => detail.status == "success")
            .length
        : 0;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Dashboard Saya',
                  style: blackTextStyle.copyWith(
                    fontSize: 16,
                    fontWeight: black,
                  ),
                ),
                Text(
                  DateFormat('d MMMM yyyy', 'id_ID').format(DateTime.now()),
                  style: blackTextStyle.copyWith(
                      fontSize: 12, fontWeight: regular),
                )
              ],
            ),
            const SizedBox(
              height: 20,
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
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bulan',
                            style: blackTextStyle.copyWith(
                              fontSize: 14,
                              fontWeight: bold,
                            ),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Container(
                            height: 40,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: greyOpBackgroundColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: DropdownButtonFormField<String>(
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.fromLTRB(16, 0, 16, 9),
                              ),
                              dropdownColor: greyOpBackgroundColor,
                              style: blackTextStyle,
                              value: selectedMonth,
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedMonth = newValue!;
                                });

                                String formattedMonth =
                                    monthMap[selectedMonth] ?? "";
                                // Debugging

                                context.read<HomeBloc>().add(FilterTransactions(
                                    month: formattedMonth, year: selectedYear));
                              },
                              items: monthMap.keys
                                  .map<DropdownMenuItem<String>>(
                                      (String month) {
                                return DropdownMenuItem<String>(
                                  value: month,
                                  child: Text(month),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tahun',
                            style: blackTextStyle.copyWith(
                              fontSize: 14,
                              fontWeight: bold,
                            ),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Container(
                            height: 40,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: greyOpBackgroundColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: DropdownButtonFormField<String>(
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.fromLTRB(16, 0, 16, 9),
                              ),
                              dropdownColor: greyOpBackgroundColor,
                              style: blackTextStyle,
                              value: selectedYear,
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedYear = newValue!;
                                });
                                String formattedMonth =
                                    monthMap[selectedMonth] ?? "";
                                // Debugging

                                context.read<HomeBloc>().add(FilterTransactions(
                                    month: formattedMonth, year: selectedYear));
                              },
                              items: years
                                  .map<DropdownMenuItem<String>>((String year) {
                                return DropdownMenuItem<String>(
                                  value: year,
                                  child: Text(year),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              padding: const EdgeInsets.all(10),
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
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: blueColor,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.library_books_sharp,
                        color: whiteColor,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total Pengujian",
                        style: blackTextStyle.copyWith(
                          fontSize: 14,
                          fontWeight: bold,
                        ),
                      ),
                      Text(
                        '${filteredTransactions.isEmpty ? 0 : filteredTransactions.length}',
                        style: blackTextStyle.copyWith(
                          fontSize: 14,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              padding: const EdgeInsets.all(10),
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
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.wallet_outlined,
                        color: blueColor,
                        size: 23,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Status Pembayaran",
                        style: blackTextStyle.copyWith(
                          fontSize: 14,
                          fontWeight: bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: greyOpBackgroundColor,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 100,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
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
                                    const SizedBox(width: 4),
                                    Text(
                                      "Pending",
                                      style: whiteTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "${pendingCount > 0 ? pendingCount : 0}", // Pastikan tidak null
                                style: blackTextStyle.copyWith(
                                  fontSize: 14,
                                  fontWeight: extrabold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: greyOpBackgroundColor,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 100,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: greenColor,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline,
                                      color: whiteColor,
                                      size: 19,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      "Success",
                                      style: whiteTextStyle.copyWith(
                                        fontSize: 12,
                                        fontWeight: bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                "${successCount > 0 ? successCount : 0}", // Pastikan tidak null
                                style: blackTextStyle.copyWith(
                                  fontSize: 14,
                                  fontWeight: extrabold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
