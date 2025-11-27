import 'package:flutter/material.dart';

class DraggableWidget extends StatefulWidget {
  final Map<String, dynamic> data;
  final Function(double, double) onUpdate;

  const DraggableWidget({
    Key? key,
    required this.data,
    required this.onUpdate,
  }) : super(key: key);

  @override
  State<DraggableWidget> createState() => _DraggableWidgetState();
}

class _DraggableWidgetState extends State<DraggableWidget> {
  late double x, y;

  @override
  void initState() {
    super.initState();
    x = (widget.data["x"] ?? 30).toDouble();
    y = (widget.data["y"] ?? 20).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    Widget content;

    switch (widget.data["type"]) {
      case "Text":
        content = Text(
          widget.data["props"]["text"] ?? "Text",
          style: TextStyle(
            fontSize: (widget.data["props"]["fontSize"] ?? 16).toDouble(),
            color: Colors.black,
          ),
        );
        break;

      case "Image":
        content = Image.network(
          widget.data["props"]["url"],
          width: size.width * 0.59,
          height: size.height * 0.4,
          fit: BoxFit.cover,
        );
        break;

      case "Video":
        content = Container(
          width: size.width * 0.59,
          height: size.height * 0.3,
          color: Colors.black12,
          child: Center(child: Text(widget.data["props"]["url"] ?? "Video ")),
        );
        break;

      case "LiveData":
        String fullText = widget.data["props"]["display"] ?? "Live Data";

        String tempPrefix = "Temperature:";
        int tempIndex = fullText.indexOf(tempPrefix);

        Widget formattedText;

        if (tempIndex != -1) {
          String before = fullText.substring(0, tempIndex);

          // Extract the whole temperature segment
          String afterTemp =
              fullText.substring(tempIndex + tempPrefix.length).trim();

          // Split Temperature: 23 °C  →  value = "23 °C"
          List<String> parts = afterTemp.split(" ");
          String tempValue =
              parts.take(2).join(" "); // first two tokens (23 °C)
          String afterValue = afterTemp.substring(tempValue.length).trim();

          formattedText = RichText(
            text: TextSpan(
              children: [
                /// BEFORE TEMPERATURE TEXT (Normal)
                TextSpan(
                  text: before,
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),

                /// "Temperature:" LABEL (Normal)
                TextSpan(
                  text: "$tempPrefix ",
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),

                /// TEMPERATURE VALUE ONLY (Colored)
                TextSpan(
                  text: "$tempValue ",
                  style: const TextStyle(
                    color: Colors.red, // Only this changes color
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                /// TEXT AFTER TEMPERATURE VALUE (Normal)
                TextSpan(
                  text: afterValue,
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),
              ],
            ),
          );
        } else {
          formattedText = Text(fullText);
        }

        content = Container(
          padding: EdgeInsets.all(size.width * 0.02),
          width: size.width * 0.59,
          height: size.height,
          color: Colors.white,
          child: SingleChildScrollView(child: formattedText),
        );
        break;

      default:
        content = const Text("Unknown Widget");
    }

    return Positioned(
      left: x,
      top: y,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            x += details.delta.dx;
            y += details.delta.dy;
            widget.onUpdate(x, y);
          });
        },
        child: Container(
          //padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black12),
            borderRadius: BorderRadius.circular(4),
          ),
          child: content,
        ),
      ),
    );
  }
}
