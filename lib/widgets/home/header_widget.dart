import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('images/pp.jpg'),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome,',
                  style: Theme
                      .of(
                    context,
                  )
                      .textTheme
                      .displayMedium!
                      .copyWith(fontSize: 20),
                ),
                Text(
                  'Muizdeen Adeyemi',
                  style: Theme
                      .of(context)
                      .textTheme
                      .displaySmall,
                ),
              ],
            ),
          ],
        ),

        IconButton(
          onPressed: () {},
          icon: Icon(Icons.notifications_none, size: 28.0),
        ),
      ],
    );
  }
}
