import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../data/models/chat_model.dart';

class ChatDetailController extends GetxController {
  final senderName = ''.obs;
  final messageCtrl = TextEditingController();
  final messages = <ChatMessage>[].obs;

  @override
  void onInit() {
    super.onInit();
    senderName.value = Get.arguments?.toString() ?? 'David Peter';
    messages.assignAll(MockChats.messages);
  }

  void sendMessage() {
    if (messageCtrl.text.trim().isEmpty) return;
    messages.add(ChatMessage(
      senderName: 'Me', message: messageCtrl.text.trim(),
      time: 'Now', isMe: true,
    ));
    messageCtrl.clear();
  }

  @override
  void onClose() { messageCtrl.dispose(); super.onClose(); }
}
