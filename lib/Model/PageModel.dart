class PageModel {
  String title;
  int width;
  int height;
  List<Map<String, dynamic>> widgets;

  PageModel({
    required this.title,
    required this.width,
    required this.height,
    required this.widgets,
  });
}
