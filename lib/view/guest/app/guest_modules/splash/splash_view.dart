// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'splash_controller.dart';
//
// class SplashView extends GetView<SplashController> {
//   const SplashView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color(0xFFFFB8A0),
//               Color(0xFFFFCFBF),
//               Color(0xFFFFF0EC),
//             ],
//             stops: [0.0, 0.45, 1.0],
//           ),
//         ),
//         child: Stack(
//           children: [
//             // Geometric background shapes
//             Positioned(top: -40, right: -60, child: _Triangle(size: 200, color: Colors.white.withValues(alpha: 0.15))),
//             Positioned(bottom: 60, left: -80, child: _Triangle(size: 250, color: Colors.white.withValues(alpha: 0.12))),
//             Positioned(top: 120, left: -30, child: _Triangle(size: 120, color: Colors.white.withValues(alpha: 0.1))),
//             Positioned(bottom: -20, right: 40, child: _Triangle(size: 160, color: Colors.white.withValues(alpha: 0.1))),
//             // Logo
//             Center(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: 72,
//                     height: 72,
//                     decoration: const BoxDecoration(
//                       color: Color(0xFFFF5722),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Center(
//                       child: Text('S',
//                         style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   const Text('Ozie Solution',
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF1A1A1A),
//                       letterSpacing: 0.3,
//                     )),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _Triangle extends StatelessWidget {
//   final double size;
//   final Color color;
//   const _Triangle({required this.size, required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomPaint(
//       size: Size(size, size),
//       painter: _TrianglePainter(color: color),
//     );
//   }
// }
//
// class _TrianglePainter extends CustomPainter {
//   final Color color;
//   _TrianglePainter({required this.color});
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()..color = color;
//     final path = Path()
//       ..moveTo(size.width / 2, 0)
//       ..lineTo(size.width, size.height)
//       ..lineTo(0, size.height)
//       ..close();
//     canvas.drawPath(path, paint);
//   }
//   @override
//   bool shouldRepaint(_) => false;
// }
