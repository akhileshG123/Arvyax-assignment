class Ambience {
  final String id;
  final String title;
  final String tag;
  final int duration; // in seconds
  final String durationLabel;
  final String description;
  final String imageUrl;
  final List<String> sensoryRecipe;
  final String audioAsset;
  final String color;

  const Ambience({
    required this.id,
    required this.title,
    required this.tag,
    required this.duration,
    required this.durationLabel,
    required this.description,
    required this.imageUrl,
    required this.sensoryRecipe,
    required this.audioAsset,
    required this.color,
  });

  factory Ambience.fromJson(Map<String, dynamic> json) {
    return Ambience(
      id: json['id'] as String,
      title: json['title'] as String,
      tag: json['tag'] as String,
      duration: json['duration'] as int,
      durationLabel: json['durationLabel'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      sensoryRecipe: List<String>.from(json['sensoryRecipe'] as List),
      audioAsset: json['audioAsset'] as String,
      color: json['color'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'tag': tag,
      'duration': duration,
      'durationLabel': durationLabel,
      'description': description,
      'imageUrl': imageUrl,
      'sensoryRecipe': sensoryRecipe,
      'audioAsset': audioAsset,
      'color': color,
    };
  }
}
