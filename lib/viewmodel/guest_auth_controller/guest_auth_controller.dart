
import 'dart:io';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class GuestAuthController extends GetxController {

  var isTermsAccepted = false.obs;
  final ImagePicker _picker = ImagePicker();

  Rx<File?> selectedImage = Rx<File?>(null);

  void toggleTerms(bool? value) {
    isTermsAccepted.value = value ?? false;
  }

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  void showImageSource() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Camera"),
                onTap: () async {
                  Get.back();
                  final image = await _picker.pickImage(source: ImageSource.camera);
                  if (image != null) selectedImage.value = File(image.path);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Gallery"),
                onTap: () async {
                  Get.back();
                  final image = await _picker.pickImage(source: ImageSource.gallery);
                  if (image != null) selectedImage.value = File(image.path);
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

}
