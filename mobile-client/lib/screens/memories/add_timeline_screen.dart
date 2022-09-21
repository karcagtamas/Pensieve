import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/memories/timeline_creator_bloc/timeline_creator_bloc.dart';
import 'package:pensieve/components/memories/timeline/timeline_category_selector.dart';
import 'package:pensieve/components/memories/timeline/timeline_creator.dart';
import 'package:pensieve/enums/timeline_category.enum.dart';
import 'package:pensieve/helpers/snackbar.helper.dart';

class AddTimelineScreen extends StatefulWidget {
  const AddTimelineScreen({super.key});

  @override
  State<AddTimelineScreen> createState() => _AddTimelineScreenState();
}

class _AddTimelineScreenState extends State<AddTimelineScreen> {
  TimelineCategory? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 30),
      child: BlocListener<TimelineCreatorBloc, TimelineCreatorState>(
        listener: (ctx, state) {
          if (state is TimelineCreatorFailure) {
            SnackbarHelper.showError(
              ctx,
              'Error during Timeline creating.',
            );
          } else if (state is TimelineCreatorSuccess) {
            SnackbarHelper.showSuccess(
              ctx,
              'Timeline persisted.',
            );
            setState(() => selectedCategory = null);
          }
        },
        child: selectedCategory == null
            ? TimelineCategorySelector(
                onSelect: (cat) {
                  setState(() => selectedCategory = cat);
                },
              )
            : TimelineCreator(
                category: selectedCategory!,
                onCancel: () => setState(() => selectedCategory = null),
                onSubmit: (model) {
                  BlocProvider.of<TimelineCreatorBloc>(context)
                      .add(TimelineCreatorSubmitButtonPressed(model));
                },
              ),
      ),
    );
  }
}
