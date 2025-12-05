// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../cubits/weather_cubit.dart';
// import '../cubits/weather_states.dart';
// import '../services/voice_service.dart';
// import '../services/tts_service.dart';
// import 'weather_home.dart';

// class SearchCityPage extends StatefulWidget {
//   const SearchCityPage({super.key});

//   @override
//   State<SearchCityPage> createState() => _SearchCityPageState();
// }

// class _SearchCityPageState extends State<SearchCityPage> {
//   final TextEditingController controller = TextEditingController();
//   final VoiceService voice = VoiceService();
//   final tts = TtsService.instance;

//   bool isListening = false;
//   bool isSearching = false;

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(const Duration(seconds: 1), () {
//       tts.speakWeather(
//         key: "search_page_intro",
//         tip: "مرحباً! اكتب أو قل اسم المدينة.",
//       );
//     });
//   }

//   Future<void> _startVoice() async {
//     setState(() => isListening = true);

//     // تحقق من إذن الميكروفون والخدمة
//     if (!await voice.checkPermission()) {
//       setState(() => isListening = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("لا يمكن الوصول للميكروفون. تأكد من الأذونات."),
//         ),
//       );
//       return;
//     }

//     final result = await voice.listenOnce();

//     setState(() => isListening = false);

//     if (result == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("ميزة التعرف على الصوت غير متاحة على هذا الجهاز."),
//         ),
//       );
//       return;
//     }

//     controller.text = result;
//   }

//   Future<void> _search() async {
//     final text = controller.text.trim();
//     if (text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("من فضلك اكتب أو قل اسم المدينة")),
//       );
//       return;
//     }

//     setState(() => isSearching = true);

//     await tts.stop();
//     voice.stop();
//     tts.reset();

//     try {
//       await context.read<WeatherCubit>().fetchWeather(cityName: text);

//       Navigator.of(
//         context,
//       ).pushReplacement(MaterialPageRoute(builder: (_) => const WeatherHome()));
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("حدث خطأ: ${e.toString()}")));
//     } finally {
//       setState(() => isSearching = false);
//     }
//   }

//   @override
//   void dispose() {
//     tts.stop();
//     voice.stop();
//     tts.reset();
//     controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage(
//                   "assets/images/Weather_icons/weather_back2.jpg",
//                 ),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   const Text(
//                     "ابحث عن مدينة",
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   TextField(
//                     controller: controller,
//                     textAlign: TextAlign.right,
//                     textDirection: TextDirection.rtl,
//                     keyboardType: TextInputType.text,
//                     style: const TextStyle(color: Colors.black),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.white.withOpacity(0.8),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       hintText: "اكتب اسم المدينة",
//                       hintStyle: const TextStyle(color: Colors.black54),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: isSearching ? null : _search,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             foregroundColor: Colors.black,
//                             padding: const EdgeInsets.symmetric(vertical: 14),
//                           ),
//                           child: isSearching
//                               ? const SizedBox(
//                                   height: 20,
//                                   width: 20,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                   ),
//                                 )
//                               : const Text(
//                                   "بحث",
//                                   style: TextStyle(fontSize: 18),
//                                 ),
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       FloatingActionButton(
//                         onPressed: isListening ? null : _startVoice,
//                         backgroundColor: isListening ? Colors.red : Colors.blue,
//                         child: Icon(isListening ? Icons.mic : Icons.mic_none),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 25),
//                   BlocBuilder<WeatherCubit, WeatherState>(
//                     builder: (context, state) {
//                       if (state is WeatherLoading) {
//                         return const CircularProgressIndicator();
//                       }
//                       if (state is WeatherError) {
//                         return Text(
//                           state.message,
//                           style: const TextStyle(color: Colors.red),
//                         );
//                       }
//                       return const SizedBox();
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
