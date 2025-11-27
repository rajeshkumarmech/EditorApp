
import 'package:editorapp/Presentation/Pageeditorscreen.dart';
import 'package:flutter/material.dart';

void main() => runApp(EditorApp());

class EditorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page Editor',
      theme: ThemeData(primarySwatch: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: EditorHome(),
    );
  }
}

// class EditorHome extends StatefulWidget {
//   @override
//   State<EditorHome> createState() => _EditorHomeState();
// }

// class _EditorHomeState extends State<EditorHome> {
//   final double canvasW = 800;
//   final double canvasH = 1000;
//   List<Map<String, dynamic>> widgetsOnPage = [];
//   String pageTitle = "My Lesson";

//   // ---------------- Add Elements ----------------
//   void addText() {
//     final id = Uuid().v4();
//     widgetsOnPage.add({
//       "id": id,
//       "type": "Text",
//       "x": 20,
//       "y": 20,
//       "props": {
//         "text": "New text",
//         "fontSize": 18,
//         "color": "#222222",
//       }
//     });
//     setState(() {});
//   }

//   void addImage() {
//     final id = Uuid().v4();
//     widgetsOnPage.add({
//       "id": id,
//       "type": "Image",
//       "x": 20,
//       "y": 120,
//       "props": {
//         "url": "https://picsum.photos/seed/$id/400/250",
//       }
//     });
//     setState(() {});
//   }

//   void addVideo() {
//     final id = Uuid().v4();
//     widgetsOnPage.add({
//       "id": id,
//       "type": "Video",
//       "x": 20,
//       "y": 400,
//       "props": {
//         "url":
//             "https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4",
//       }
//     });
//     setState(() {});
//   }

//   void addLiveData() {
//     final id = Uuid().v4();
//     widgetsOnPage.add({
//       "id": id,
//       "type": "LiveData",
//       "x": 20,
//       "y": 600,
//       "props": {
//         "source": "sim_sensor",
//         "display": "Temperature: 23 °C",
//       }
//     });
//     setState(() {});
//   }

//   // ---------------- Export JSON ----------------
//   Future<void> exportJson() async {
//     final pageData = {
//       "pageTitle": pageTitle,
//       "pageWidth": canvasW.toInt(),
//       "pageHeight": canvasH.toInt(),
//       "orientation": "portrait",
//       "widgets": widgetsOnPage
//           .map((w) => {
//                 "id": w["id"],
//                 "type": w["type"],
//                 "x": w["x"],
//                 "y": w["y"],
//                 "props": w["props"]
//               })
//           .toList(),
//     };

//     const encoder = JsonEncoder.withIndent('  ');
//     final jsonStr = encoder.convert(pageData);

//     String? output = await FilePicker.platform.saveFile(
//       dialogTitle: 'Save Page JSON',
//       fileName: 'page_${DateTime.now().millisecondsSinceEpoch}.json',
//       type: FileType.custom,
//       allowedExtensions: ['json'],
//     );

//     if (output == null) return;

//     final file = File(output);
//     await file.writeAsString(jsonStr);
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("✅ JSON saved to $output")),
//     );
//   }

//   // ---------------- UI ----------------
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('📘 Page Editor'),
//         actions: [
//           TextButton(
//             onPressed: exportJson,
//             child: Text("Export JSON", style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//       body: Row(
//         children: [
//           // -------- Toolbar --------
//           Container(
//             width: 180,
//             color: Colors.grey[200],
//             padding: const EdgeInsets.all(8),
//             child: Column(
//               children: [
//                 ElevatedButton(onPressed: addText, child: Text("Add Text")),
//                 ElevatedButton(onPressed: addImage, child: Text("Add Image")),
//                 ElevatedButton(onPressed: addVideo, child: Text("Add Video")),
//                 ElevatedButton(
//                     onPressed: addLiveData, child: Text("Add Live Data")),
//                 const SizedBox(height: 20),
//                 TextField(
//                   decoration: InputDecoration(labelText: "Page Title"),
//                   onChanged: (v) => pageTitle = v,
//                 ),
//               ],
//             ),
//           ),

//           // -------- Canvas --------
//           Expanded(
//             child: Center(
//               child: Container(
//                 width: canvasW,
//                 height: canvasH,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   border: Border.all(color: Colors.black26),
//                 ),
//                 child: Stack(
//                   children: widgetsOnPage.map((w) {
//                     return DraggableWidget(
//                       data: w,
//                       onUpdate: (newX, newY) {
//                         w["x"] = newX;
//                         w["y"] = newY;
//                         setState(() {});
//                       },
//                     );
//                   }).toList(),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ---------------- Draggable Widget ----------------
// class DraggableWidget extends StatefulWidget {
//   final Map<String, dynamic> data;
//   final Function(double, double) onUpdate;

//   const DraggableWidget({
//     Key? key,
//     required this.data,
//     required this.onUpdate,
//   }) : super(key: key);

//   @override
//   State<DraggableWidget> createState() => _DraggableWidgetState();
// }

// class _DraggableWidgetState extends State<DraggableWidget> {
//   late double x, y;

//   @override
//   void initState() {
//     super.initState();
//     x = (widget.data["x"] ?? 20).toDouble();
//     y = (widget.data["y"] ?? 20).toDouble();
//   }

//   @override
//   Widget build(BuildContext context) {
//     Widget content;

//     switch (widget.data["type"]) {
//       case "Text":
//         content = Text(
//           widget.data["props"]["text"] ?? "Text",
//           style: TextStyle(
//             fontSize: (widget.data["props"]["fontSize"] ?? 16).toDouble(),
//             color: Colors.black,
//           ),
//         );
//         break;

//       case "Image":
//         content = Image.network(
//           widget.data["props"]["url"],
//           width: 200,
//           height: 120,
//           fit: BoxFit.cover,
//         );
//         break;

//       case "Video":
//         content = Container(
//           width: 240,
//           height: 140,
//           color: Colors.black12,
//           child: Center(child: Text("🎬 Video Placeholder")),
//         );
//         break;

//       case "LiveData":
//         content = Container(
//           width: 200,
//           height: 40,
//           color: Colors.yellow[100],
//           child: Center(
//             child: Text(widget.data["props"]["display"] ?? "Live Data"),
//           ),
//         );
//         break;

//       default:
//         content = Text("Unknown Widget");
//     }

//     return Positioned(
//       left: x,
//       top: y,
//       child: GestureDetector(
//         onPanUpdate: (details) {
//           setState(() {
//             x += details.delta.dx;
//             y += details.delta.dy;
//             widget.onUpdate(x, y);
//           });
//         },
//         child: Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.black12),
//             borderRadius: BorderRadius.circular(4),
//           ),
//           child: content,
//         ),
//       ),
//     );
//   }
// }
