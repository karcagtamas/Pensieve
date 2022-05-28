import 'package:flutter/material.dart';
import 'package:pensieve/components/memories/memory_quick_image.dart';

class MemoryMakerScreen extends StatelessWidget {
  const MemoryMakerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.only(bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MemoryQuickImage(
              onTap: () {},
            ),
            const SizedBox(
              height: 20,
            ),
            _getEditor(context, Icons.message, "Add text to it"),
            const SizedBox(
              height: 20,
            ),
            _getEditor(context, Icons.mic, "Add your voice to it"),
            const SizedBox(
              height: 20,
            ),
            // TODO: design
            DropdownButtonFormField<String>(
              items: const [
                DropdownMenuItem(
                  value: "family",
                  child: Text("Family"),
                ),
                DropdownMenuItem(
                  value: "friends",
                  child: Text("Friends"),
                ),
                DropdownMenuItem(
                  value: "work",
                  child: Text("Work"),
                ),
                DropdownMenuItem(
                  value: "studies",
                  child: Text("Studies"),
                ),
              ],
              onChanged: (o) {},
            ),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Save to Memories'),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Save to My Film'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _getEditor(
    BuildContext ctx,
    IconData icon,
    String text,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Theme.of(ctx).primaryColor,
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(60),
            ),
            child: Text(
              text,
              textAlign: TextAlign.center,
            ),
          ),
        )
      ],
    );
  }
}
