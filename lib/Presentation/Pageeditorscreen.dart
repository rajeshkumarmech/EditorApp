import 'dart:convert';
import 'dart:io';
import 'package:editorapp/Core/Common_Widgets/Commonbutton.dart';
import 'package:editorapp/Core/Theme/Texttheme.dart';
import 'package:editorapp/Model/PageModel.dart';
import 'package:editorapp/Presentation/Draggble.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';

class EditorHome extends StatefulWidget {
  @override
  State<EditorHome> createState() => _EditorHomeState();
}

class _EditorHomeState extends State<EditorHome> {
  final double canvasW = 800;
  final double canvasH = 1000;

  List<PageModel> pages = [];
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    pages.add(PageModel(
      title: "Page 1",
      width: canvasW.toInt(),
      height: canvasH.toInt(),
      widgets: [],
    ));
  }

  // ---------------- Add New Page ----------------
  void addNewPage() {
    pages.add(PageModel(
      title: "Page ${pages.length + 1}",
      width: canvasW.toInt(),
      height: canvasH.toInt(),
      widgets: [],
    ));
    currentPage = pages.length - 1;
    setState(() {});
  }

  // ---------------- Add Elements ----------------
  void addText() {
    final id = const Uuid().v4();
    pages[currentPage].widgets.add({
      "id": id,
      "type": "Text",
      "x": 20,
      "y": 20,
      "props": {
        "text": "Butterfly Photography",
        "fontSize": 18,
        "color": "#222222",
      }
    });
    setState(() {});
  }

  void addImage() {
    final id = const Uuid().v4();
    pages[currentPage].widgets.add({
      "id": id,
      "type": "Image",
      "x": 20,
      "y": 120,
      "props": {
        "url": "https://picsum.photos/seed/$id/400/250",
      }
    });
    setState(() {});
  }

  void addVideo() {
    final id = const Uuid().v4();
    pages[currentPage].widgets.add({
      "id": id,
      "type": "Video",
      "x": 20,
      "y": 400,
      "props": {
        "url":
            "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
      }
    });
    setState(() {});
  }

  void addLiveData() {
    final id = const Uuid().v4();
    pages[currentPage].widgets.add({
      "id": id,
      "type": "LiveData",
      "x": 20,
      "y": 600,
      "props": {
        "source": "sim_sensor",
        "display":
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.Temperature: 23 °C",
      }
    });
    setState(() {});
  }

  // ---------------- Export JSON for Selected Page ---------------

  Future<void> exportJson() async {
    PageModel p = pages[currentPage];

    final pageData = {
      "pageTitle": p.title,
      "pageWidth": p.width,
      "pageHeight": p.height,
      "orientation": "portrait",
      "widgets": p.widgets,
    };

    final encoder = const JsonEncoder.withIndent('  ');
    final jsonStr = encoder.convert(pageData);

    // Convert JSON to bytes (Web requirement)
    final bytes = Uint8List.fromList(utf8.encode(jsonStr));

    if (kIsWeb) {
      // ---------- WEB SAVE ----------
      await FilePicker.platform.saveFile(
        dialogTitle: 'Save JSON for ${p.title}',
        fileName: '${p.title.replaceAll(" ", "_")}.json',
        bytes: bytes,
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
    } else {
      // ---------- MOBILE / DESKTOP SAVE ----------
      String? path = await FilePicker.platform.saveFile(
        dialogTitle: 'Save JSON for ${p.title}',
        fileName: '${p.title.replaceAll(" ", "_")}.json',
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (path == null) return;

      await File(path).writeAsString(jsonStr);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Saved ${p.title} JSON")),
    );
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    PageModel active = pages[currentPage];

    return Scaffold(
      appBar: AppBar(
        title: const Text(' Page Editor'),
        actions: [
          DropdownButton<int>(
            value: currentPage,
            dropdownColor: Colors.white,
            style: const TextStyle(color: Colors.deepPurple),
            underline: const SizedBox(),
            onChanged: (v) {
              setState(() => currentPage = v!);
            },
            items: List.generate(
              pages.length,
              (i) => DropdownMenuItem(
                value: i,
                child: Text("Page ${i + 1}"),
              ),
            ),
          ),
          SizedBox(
            width: size.width * 0.02,
          ),
          CustomButton(
            text: 'Add Page',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            height: size.height * 0.05,
            width: size.width * 0.1,
            backgroundColor: Colors.deepPurpleAccent,
            fontType: FontType.poppins,
            onTap: addNewPage,
          ),
          SizedBox(
            width: size.width * 0.02,
          ),
          CustomButton(
            text: 'Export json',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            height: size.height * 0.05,
            width: size.width * 0.1,
            backgroundColor: Colors.deepPurpleAccent,
            fontType: FontType.poppins,
            onTap: exportJson,
          ),
          SizedBox(
            width: size.width * 0.02,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Row(
          children: [
            // -------- Toolbar --------
            Container(
              width: size.width * 0.18,
              color: Colors.grey[200],
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Text("Editing: ${active.title}"),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  CustomButton(
                    text: 'Add Text',
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    height: size.height * 0.05,
                    width: size.width * 0.15,
                    backgroundColor: Colors.deepPurpleAccent,
                    fontType: FontType.poppins,
                    onTap: addText,
                  ),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  CustomButton(
                    text: 'Add Image',
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    height: size.height * 0.05,
                    width: size.width * 0.15,
                    backgroundColor: Colors.deepPurpleAccent,
                    fontType: FontType.poppins,
                    onTap: addImage,
                  ),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  CustomButton(
                    text: 'Add Video',
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    height: size.height * 0.05,
                    width: size.width * 0.15,
                    backgroundColor: Colors.deepPurpleAccent,
                    fontType: FontType.poppins,
                    onTap: addVideo,
                  ),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  CustomButton(
                    text: 'Add Live Data',
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    height: size.height * 0.05,
                    width: size.width * 0.155,
                    backgroundColor: Colors.deepPurpleAccent,
                    fontType: FontType.poppins,
                    onTap: addLiveData,
                  ),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  TextField(
                    decoration: const InputDecoration(labelText: "Page Title"),
                    onChanged: (v) => active.title = v,
                  ),
                ],
              ),
            ),

            // -------- Canvas --------
            Expanded(
              child: Center(
                child: Container(
                  width: active.width.toDouble(),
                  height: active.height.toDouble(),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black26),
                  ),
                  child: Stack(
                    children: active.widgets.map((w) {
                      return DraggableWidget(
                        data: w,
                        onUpdate: (newX, newY) {
                          w["x"] = newX;
                          w["y"] = newY;
                          setState(() {});
                        },
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
