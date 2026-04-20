import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import '../../../../../data/models/chat_model.dart';

class ChatController extends GetxController {
  List<ChatMessage> get conversations => MockChats.conversations;
  void openChat(ChatMessage chat) => Get.toNamed(Routes.chatDetail, arguments: chat.senderName);
}
