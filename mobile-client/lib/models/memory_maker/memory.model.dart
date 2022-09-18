import 'package:pensieve/models/memory_maker/file.model.dart';
import 'package:pensieve/models/model.dart';

class MemoryModel extends AbstractModel {
  final int timelineId;
  final String title;
  final int categoryId;
  final List<FileModel> files;
  final DateTime dateTime;
  final FileModel? narration;
  final String? place;
  final String? musicLink;
  final String? tags;
  final String? emotions;
  final String? description;
  final bool saveToFilm;

  MemoryModel({
    required this.timelineId,
    required this.title,
    required this.categoryId,
    required this.files,
    required this.dateTime,
    this.narration,
    this.place,
    this.musicLink,
    this.tags,
    this.emotions,
    this.description,
    required this.saveToFilm,
  });

  @override
  Map<String, dynamic> toJSONMap() {
    return {
      "timelineId": timelineId,
      "title": title,
      "categoryId": categoryId,
      "files": files.map((e) => e.toJSONMap()).toList(),
      "dateTime": dateTime.toIso8601String(),
      "narration": narration?.toJSONMap(),
      "place": place,
      "musicLink": musicLink,
      "tags": tags,
      "emotions": emotions,
      "description": description,
      "saveToFilm": saveToFilm,
    };
  }
}
