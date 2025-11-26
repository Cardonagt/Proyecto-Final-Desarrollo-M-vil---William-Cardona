import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final Map user;
  ProfileScreen({required this.user});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Map currentUser;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    currentUser = widget.user;
  }

  void _pickImage() async {
    // En Chrome, pickImage abre el selector de archivos automáticamente
    final XFile? photo = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (photo == null) return;

    final bytes = await photo.readAsBytes();
    final String base64Image = base64Encode(bytes);

    final res = await ApiService.updatePhoto(currentUser['_id'], base64Image);
    if (res['success']) {
      setState(() => currentUser = res['data']['user']);
    }
  }

  @override
  Widget build(BuildContext context) {
    ImageProvider? imageProvider;
    if (currentUser['photo'] != null && currentUser['photo'].toString().length > 50) {
       String cleanBase64 = currentUser['photo'].toString().replaceAll(RegExp(r'data:image\/.*;base64,'), '');
       try {
         imageProvider = MemoryImage(base64Decode(cleanBase64));
       } catch (e) {}
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Perfil"), 
        actions: [IconButton(icon: Icon(Icons.logout), onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen())))],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 80,
                backgroundColor: Colors.grey,
                backgroundImage: imageProvider,
                child: imageProvider == null ? Icon(Icons.camera_alt, size: 50, color: Colors.white) : null,
              ),
            ),
            SizedBox(height: 20),
            Text(currentUser['name'], style: TextStyle(fontSize: 24)),
            Text(currentUser['email']),
          ],
        ),
      ),
    );
  }
}