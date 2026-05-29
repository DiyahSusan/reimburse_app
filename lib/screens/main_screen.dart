import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/reimburse_provider.dart';
import 'form_reimburse_screen.dart';

class MainScreen extends StatefulWidget{
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState(){
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_){
      Provider.of<ReimburseProvider>(context, listen: false).syncPendingData();
    });
  }

  @override
  Widget build(BuildContext context){
    final providerReimburse = Provider.of<ReimburseProvider>(context);
    final listData = providerReimburse.allDataReimburse;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Menu'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: (){
              providerReimburse.syncPendingData();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Synchronizing!')),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FormReimburseScreen()),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Reimbursement Form', style: TextStyle(fontSize: 14)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Reimbursement History',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),

            listData.isEmpty ?
                const Expanded(
                  child: Center(
                    child: Text('No reimbursement data.', style: TextStyle(color: Colors.grey)),
                  ),
                )
                : Expanded(
              child: ListView.builder(
                itemCount: listData.length,
                itemBuilder: (context, index){
                  final item = listData[index] as Map;
                  final bool isSynced = item['isSynced'] == true;

                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.restaurant),
                        ),
                        title: Text(item['place'] ?? '-', style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("Date: ${item['date']}"),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Rp ${item['totalCost']}",
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              isSynced ? 'Synced' : 'Pending',
                              style: TextStyle(
                                  fontSize: 11,
                                  color: isSynced ? Colors.blue : Colors.orange,
                                  fontWeight: FontWeight.bold
                              ),
                            )
                          ],
                        ),
                      ),
                  );
                }
              ),
            )
          ],
        )
      )
    );
  }
}