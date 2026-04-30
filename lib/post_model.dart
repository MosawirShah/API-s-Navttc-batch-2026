class PostModel {
  int userId;
  int id;
  String title;
  String body;

  PostModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory PostModel.fromJson(Map<String, dynamic> jsonObj) {
    return PostModel(
      userId: jsonObj["userId"],
      id: jsonObj["id"],
      title: jsonObj["title"],
      body: jsonObj["body"],
    );
  }
}
