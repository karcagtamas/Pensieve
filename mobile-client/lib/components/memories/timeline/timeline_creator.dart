import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/memories/timeline_creator_bloc/timeline_creator_bloc.dart';
import 'package:pensieve/components/common/inputs/basic_input.dart';
import 'package:pensieve/enums/timeline_category.enum.dart';
import 'package:pensieve/models/memory_maker/timeline.model.dart';

class TimelineCreator extends StatefulWidget {
  final TimelineCategory category;
  final Function() onCancel;
  final Function(TimelineModel) onSubmit;

  const TimelineCreator({
    super.key,
    required this.category,
    required this.onCancel,
    required this.onSubmit,
  });

  @override
  State<TimelineCreator> createState() => _TimelineCreatorState();
}

class _TimelineCreatorState extends State<TimelineCreator> {
  final TextEditingController titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    if (titleController.text.isEmpty) {
      titleController.text = _getTitle();
    }

    return Column(
      children: [
        Center(
          child: Text(
            _getTitleByCategory(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        const Text('Are you sure want to create a new timeline?'),
        const SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 40,
          ),
          child: BasicInput(
            textEditingController: titleController,
            labelText: 'Title',
            disabled: true,
          ),
        ),
        const SizedBox(
          height: 40,
        ),
        BlocBuilder<TimelineCreatorBloc, TimelineCreatorState>(
          builder: (context, state) {
            return state is TimelineCreatorLoading
                ? Center(
                    child: CircularProgressIndicator(
                      color: Theme.of(context).primaryColor,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: widget.onCancel,
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          final model = TimelineModel(
                            category: widget.category,
                            title: titleController.text,
                          );

                          widget.onSubmit(model);
                        },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            Theme.of(context).primaryColor,
                          ),
                          foregroundColor: MaterialStateProperty.all(
                            Colors.white,
                          ),
                        ),
                        child: const Text('Ok'),
                      ),
                    ],
                  );
          },
        ),
      ],
    );
  }

  String _getTitle() {
    switch (widget.category) {
      case TimelineCategory.private:
        return 'My';
      default:
        return '';
    }
  }

  String _getTitleByCategory() {
    switch (widget.category) {
      case TimelineCategory.private:
        return 'Create Timeline for myself';
      default:
        return '';
    }
  }
}
