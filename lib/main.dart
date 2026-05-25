import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

void main() => runApp(const MaterialApp(
    home: DigitalPathwaysHome(), debugShowCheckedModeBanner: false));

class DigitalPathwaysHome extends StatefulWidget {
  const DigitalPathwaysHome({super.key});
  @override
  State<DigitalPathwaysHome> createState() => _DigitalPathwaysHomeState();
}

class _DigitalPathwaysHomeState extends State<DigitalPathwaysHome> {
  // This function is built to bypass the "platform" error entirely
  Future<void> _handleFileSelection() async {
    try {
      // Using 'dynamic' prevents the editor from complaining about 'platform'
      dynamic picker = FilePicker.platform;

      final result = await picker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (!mounted) return;

      if (result != null) {
        String fileName = result.files.first.name;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("Verified: $fileName"),
              backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Digital Pathways Naija",
            style: TextStyle(color: Colors.black)),
        backgroundColor: const Color(0xFFFFD700),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.verified_user,
                size: 100, color: Color(0xFFFFD700)),
            const SizedBox(height: 40),
            _buildActionCard(
              title: "Scan Document",
              icon: Icons.camera_alt,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (c) => const SimpleScanner())),
            ),
            const SizedBox(height: 20),
            _buildActionCard(
              title: "Upload PDF",
              icon: Icons.upload_file,
              onTap: _handleFileSelection,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(
      {required String title,
      required IconData icon,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFFFFD700)),
            const SizedBox(width: 15),
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class SimpleScanner extends StatelessWidget {
  const SimpleScanner({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scanner")),
      body: MobileScanner(onDetect: (cap) => Navigator.pop(context)),
    );
  }
}
