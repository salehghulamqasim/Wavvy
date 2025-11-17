import 'package:flutter/material.dart';

class CustomHomeListTile extends StatelessWidget {
  const CustomHomeListTile({
    super.key,
    required this.comment,
    required this.subTitle,
    required this.img,
    required this.likes,
    required this.title,
    required this.profile_img,
  });
  final String comment;
  final String subTitle;
  final String title;
  final String img;
  final String profile_img;
  final String likes;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Color(0xffD9D9D9),
            ),
          ),
          title: Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            textAlign: TextAlign.right,
          ),
          subtitle: Text(
            subTitle,
            style: const TextStyle(
              color: Color(0xffC2C2C2),
            ),
            textAlign: TextAlign.right,
          ),
          trailing: Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(shape: BoxShape.circle, boxShadow: [
              BoxShadow(
                  offset: Offset(0, 2), blurRadius: 1, color: Color(0xffD9D9D9))
            ]),
            child: ClipOval(
              child: Image.network(
                profile_img,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xffD9D9D9)),
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    Container(
                      width: 250,
                      height: 150,
                      decoration: const BoxDecoration(color: Color(0xffD9D9D9)),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          img,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      comment,
                      style: const TextStyle(fontSize: 16),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 40,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.remove_red_eye,
                        color: Color(0xffD9D9D9),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        "42.4k",
                        style: TextStyle(color: Color(0xffC2C2C2)),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.favorite_border_outlined,
                          color: Color(0xffD9D9D9)),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        likes,
                        style: const TextStyle(color: Color(0xffC2C2C2)),
                      ),
                      const SizedBox(
                        width: 30,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
