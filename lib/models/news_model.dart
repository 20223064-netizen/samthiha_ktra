class News {
  final int id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String date;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.date,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['body'] != null && json['body'].length > 100
          ? '${json['body'].substring(0, 100)}...'
          : (json['body'] ?? ''),
      content: json['body'] ?? '',
      imageUrl: 'https://picsum.photos/id/${json['id']}/400/300',
      date: '16/04/2026', // Mock date (đề cho phép mock API)
    );
  }
}