import 'package:pensieve/enums/timeline_category.enum.dart';
import 'package:pensieve/models/model.dart';

class TimelineModel extends AbstractModel {
  final TimelineCategory category;
  final String title;

  TimelineModel({
    required this.category,
    required this.title,
  });

  @override
  Map<String, dynamic> toJSONMap() {
    return {
      "category": category.index,
      "title": title,
    };
  }
}
