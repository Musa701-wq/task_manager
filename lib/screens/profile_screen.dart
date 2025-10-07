import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager_app/controllers/profile_controller.dart';
import 'package:task_manager_app/widgets/custom_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.put(ProfileController());
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(title: "Profile Screen"),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: screenHeight * 0.2,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        File? file = await profileController.pickImage();
                        if (file != null) {
                          profileController.setImage(file);

                          // OPTIONAL: agar turant Firebase pe upload karna ho
                          String? url = await profileController.uploadImage(
                            file,
                          );
                          if (url != null) {
                            Get.snackbar("Uploaded", "Image uploaded: $url");
                          }
                        }
                      },
                      child: Obx(
                        () => CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.white,
                          backgroundImage: profileController.image.value != null
                              ? FileImage(profileController.image.value!)
                              : null,
                          child: profileController.image.value == null
                              ? const Icon(
                                  Icons.camera_alt,
                                  size: 30,
                                  color: Colors.grey,
                                )
                              : null,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    const Text(
                      "Your Name",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
