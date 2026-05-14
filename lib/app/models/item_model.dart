class ItemModel {
  final String? by;
  final int id;
  final List<int>? kids;
  final int? parent;
  final String? text;
  final int time;
  final String type;
  final String? title;
  final String? url;
  final int? score;
  ItemModel({
    this.by,
    required this.id,
    this.kids,
    this.parent,
    this.text,
    required this.time,
    required this.type,
    this.title,
    this.url,
    this.score,
  });

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      by: json['by'],
      id: json['id'],
      kids: json['kids']?.cast<int>(),
      parent: json['parent'],
      text: json['text'],
      time: json['time'],
      type: json['type'],
      title: json['title'],
      url: json['url'],
      score: json['score'],
    );
  }
  DateTime get dateTime => DateTime.fromMillisecondsSinceEpoch(time * 1000);
}
