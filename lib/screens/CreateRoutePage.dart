import 'package:b2b_app_frontend/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:b2b_app_frontend/widgets/circle_decoration.dart';
import 'package:intl/intl.dart';

class CreateRoutePage extends StatefulWidget {
  const CreateRoutePage({super.key});

  @override
  State<CreateRoutePage> createState() => _CreateRoutePageState();
}

class _CreateRoutePageState extends State<CreateRoutePage> {
  final TextEditingController _routeNameController = TextEditingController();
  final TextEditingController _stopsController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  String _selectedRouteCode = 'Route A - Morning';
  bool _isFormValid = false;

  
  int _selectedHour = 5;
  int _selectedMinute = 10;
  bool _isAm = false;

  @override
  void initState() {
    super.initState();
    _routeNameController.addListener(_validateForm);
    _stopsController.addListener(_validateForm);
    _dateController.addListener(_validateForm);
    _timeController.addListener(_validateForm);
  }

  void _validateForm() {
    final bool isValid = _routeNameController.text.isNotEmpty &&
        _stopsController.text.isNotEmpty &&
        _dateController.text.isNotEmpty &&
        _timeController.text.isNotEmpty;

    if (isValid != _isFormValid) {
      setState(() => _isFormValid = isValid);
    }
  }

 
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 4, 19),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary, 
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('EEEE  MMM dd, yyyy').format(picked);
      });
    }
  }


  void _showCustomTimePicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Container(
                padding: const EdgeInsets.all(20),
                width: 300,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("Please Schedule a time",
                        style: TextStyle(fontSize: 14, color: Colors.black)),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildTimeColumn(
                          value: _selectedHour,
                          onUp: () => setDialogState(() => _selectedHour = _selectedHour < 12 ? _selectedHour + 1 : 1),
                          onDown: () => setDialogState(() => _selectedHour = _selectedHour > 1 ? _selectedHour - 1 : 12),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(":", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                        ),
                        _buildTimeColumn(
                          value: _selectedMinute,
                          onUp: () => setDialogState(() => _selectedMinute = (_selectedMinute + 1) % 60),
                          onDown: () => setDialogState(() => _selectedMinute = _selectedMinute > 0 ? _selectedMinute - 1 : 59),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
               
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildAmPmBtn("AM", _isAm, () => setDialogState(() => _isAm = true)),
                          _buildAmPmBtn("PM", !_isAm, () => setDialogState(() => _isAm = false)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () {
                          setState(() {
                            final minStr = _selectedMinute.toString().padLeft(2, '0');
                            final period = _isAm ? "AM" : "PM";
                            _timeController.text = "${_selectedHour.toString().padLeft(2, '0')}:$minStr $period";
                          });
                          Navigator.pop(context);
                        },
                        child: const Text("Done", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTimeColumn({required int value, required VoidCallback onUp, required VoidCallback onDown}) {
    return Column(
      children: [
        IconButton(onPressed: onUp, icon: const Icon(Icons.keyboard_arrow_up, size: 30)),
        Text(value.toString().padLeft(2, '0'), style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w500)),
        IconButton(onPressed: onDown, icon: const Icon(Icons.keyboard_arrow_down, size: 30)),
      ],
    );
  }

  Widget _buildAmPmBtn(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.transparent : AppColors.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(label, style: TextStyle(
          color: isSelected ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
        )),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const TopLeftCircles(isLogo: true),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  _buildHeader(context),
                  const SizedBox(height: 40),
                  _buildDropdownField('Route Code'),
                  const SizedBox(height: 25),
                  _buildInputField('Route Name', 'Colombo To Avissavella', _routeNameController),
                  const SizedBox(height: 25),
                  _buildInputField('Stops (Comma Separated)', 'Stop 1, Stop 2...', _stopsController),
                  const SizedBox(height: 25),
                  GestureDetector(
                    onTap: () => _selectDate(context),
                    child: AbsorbPointer(
                      child: _buildInputField('Date', 'Schedule A Date', _dateController),
                    ),
                  ),
                  const SizedBox(height: 25),
                  GestureDetector(
                    onTap: () => _showCustomTimePicker(context),
                    child: AbsorbPointer(
                      child: _buildInputField('Time', 'Schedule A Time', _timeController),
                    ),
                  ),
                  const SizedBox(height: 50),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _isFormValid ? () {} : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        disabledBackgroundColor: AppColors.primaryLight,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Create Route',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_circle_left_outlined, size: 32, color: Colors.black),
          ),
          const SizedBox(width: 10),
          const Text('Create route',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.black)),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black45, fontSize: 14)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10, offset: const Offset(0, 5)),
            ],
          ),
          child: TextField(
            controller: controller,
            style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.black12, fontSize: 14),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black45, fontSize: 14)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10, offset: const Offset(0, 5)),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedRouteCode,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black45),
              onChanged: (val) => setState(() => _selectedRouteCode = val!),
              items: ['Route A - Morning', 'Route A - Evening', 'Route B - Morning']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(color: Colors.black)))).toList(),
            ),
          ),
        ),
      ],
    );
  }
}