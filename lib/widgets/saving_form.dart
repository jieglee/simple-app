import 'package:flutter/material.dart';

class SavingForm extends StatefulWidget {
  final void Function(double target, int days, bool isWeekly) onSubmit;

  const SavingForm({super.key, required this.onSubmit});

  @override
  State<SavingForm> createState() => _SavingFormState();
}

class _SavingFormState extends State<SavingForm> {
  final _targetController = TextEditingController();
  final _daysController = TextEditingController();
  bool _isWeekly = false;

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _targetController,
            decoration: InputDecoration(
              labelText: "Target Tabungan (Rp) 💰",
              filled: true,
              fillColor: Colors.pink[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            keyboardType: TextInputType.number,
            validator: (val) =>
                val == null || val.isEmpty ? "Masukkan target tabungan" : null,
          ),
          const SizedBox(height: 15),
          TextFormField(
            controller: _daysController,
            decoration: InputDecoration(
              labelText: "Jumlah Hari 📅",
              filled: true,
              fillColor: Colors.pink[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            keyboardType: TextInputType.number,
            validator: (val) =>
                val == null || val.isEmpty ? "Masukkan jumlah hari" : null,
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Mau Mingguan? 🐣"),
              Switch(
                value: _isWeekly,
                onChanged: (val) {
                  setState(() => _isWeekly = val);
                },
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                final target = double.tryParse(_targetController.text) ?? 0;
                final days = int.tryParse(_daysController.text) ?? 0;
                widget.onSubmit(target, days, _isWeekly);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pinkAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: const Text("✨ Simpan Rencana ✨"),
          ),
        ],
      ),
    );
  }
}
