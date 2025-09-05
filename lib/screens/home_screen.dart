import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/saving_provider.dart';
import '../widgets/saving_form.dart';
import 'result_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: Text(
          "🌸 Kalkulator Tabungan 🌸",
          style: GoogleFonts.bagelFatOne(
            fontSize: 24,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        elevation: 3,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SavingForm(
          onSubmit: (target, days, isWeekly) {
            context.read<SavingProvider>().setPlan(target, days, isWeekly);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ResultScreen()),
            );
          },
        ),
      ),
    );
  }
}
