import 'package:flutter/material.dart';

class GenderRadioGroup extends StatelessWidget {
  final String selectedvalue;
  final Function(String) onChanged;

  const GenderRadioGroup({
    super.key,
    required this.selectedvalue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Gender',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildRadio('Male'),
            const SizedBox(width: 24),
            _buildRadio('Female'),
            const SizedBox(width: 24),
            _buildRadio('Other'),
          ],
        ),
      ],
    );
  }

  Widget _buildRadio(String value) {
    return Row(
      children: [
        Radio<String>(
          value: value,
          groupValue: selectedvalue,
          onChanged: (val) {
            if (val != null) onChanged(val);
          },
          activeColor: Colors.blue,
        ),
        Text(value),
      ],
    );
  }
}
