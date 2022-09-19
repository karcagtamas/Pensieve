import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pensieve/components/badges/badge.dart';
import 'package:pensieve/components/profile/affected_people_counter.dart';
import 'package:pensieve/components/profile/introduction_placeholder.dart';
import 'package:pensieve/components/profile/qr_code.dart';
import 'package:pensieve/dtos/user.dto.dart';

class Profile extends StatelessWidget {
  final UserDTO user;

  const Profile({
    Key? key,
    required this.user,
  }) : super(key: key);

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
            const IntroductionPlaceholder(),
            const SizedBox(
              height: 10,
            ),
            const AffectedPeopleCounter(
              value: 12,
            ),
            const SizedBox(
              height: 10,
            ),
            Divider(
              thickness: 2,
              color: Theme.of(context).primaryColor,
            ),
            Text(
              user.fullName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
            const Text(
              '#usernumber',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              user.email,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const QRCode(),
            const SizedBox(
              height: 10,
            ),
            Divider(
              thickness: 2,
              color: Theme.of(context).primaryColor,
            ),
            const Text(
              'Your Badges',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Badge(),
                Badge(),
                Badge(),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Divider(
              thickness: 2,
              color: Theme.of(context).primaryColor,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _getValueBox(
                  'Birth',
                  DateFormat('yyyy-MM-dd').format(user.birthday),
                ),
                _getValueBox('Place', 'Budapest'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _getValueBox(
    String title,
    String value,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Container(
          width: 150,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(width: 2),
            borderRadius: BorderRadius.circular(60),
            color: Colors.blue.shade50,
          ),
          child: Text(
            value,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
