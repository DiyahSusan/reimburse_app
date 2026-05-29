import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/reimburse_provider.dart';

class FormReimburseScreen extends StatefulWidget{
  const FormReimburseScreen({super.key});

  @override
  State<FormReimburseScreen> createState() => _FormReimburseScreenState();
}

class _FormReimburseScreenState extends State<FormReimburseScreen>{
  final _placeController = TextEditingController();
  final _costController = TextEditingController();
  String _selectedDate = '';

  void _selectDate() async{
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null){
      setState(() {
        _selectedDate = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
  }

  void _saveData() async{
    if (_selectedDate.isEmpty || _placeController.text.isEmpty || _costController.text.isEmpty || _costController.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All field must be filled.')),
      );
      return;
    }

    int cost = int.tryParse(_costController.text) ?? 0;

    await Provider.of<ReimburseProvider>(context, listen: false).saveReimburse(
      date: _selectedDate,
      place: _placeController.text,
      totalCost: cost,
      context: context,
    );

    if(mounted){
      Navigator.pop(context);
    }
  }

  @override
  void dispose(){
    _placeController.dispose();
    _costController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    bool isLoading = Provider.of<ReimburseProvider>(context).isLoading;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reimbursement Form'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              InkWell(
                onTap: _selectDate,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Date',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  child: Text(
                    _selectedDate.isEmpty ? 'Choose Date' : _selectedDate,
                    style: TextStyle(color: _selectedDate.isEmpty ? Colors.grey : Colors.black, fontSize: 16,),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _placeController,
                decoration: const InputDecoration(
                  labelText: 'Place',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _costController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Cost',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
              ),

              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: isLoading ? null : _saveData,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: isLoading ?
                  const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                  : const Text('Save', style: TextStyle(fontSize: 16)),
                ),
              ],
          ),
        ),
      ),
    );
  }
}