import 'package:flutter/material.dart';

class CustomSalonContainer extends StatelessWidget {
  const CustomSalonContainer(
      {super.key,
      this.onTap,
      required this.distance,
      required this.title,
      required this.subTitle,
      this.subTitle2,
      required this.img});
  final String distance;
  final String title;
  final String subTitle;
  final String? subTitle2;
  final void Function()? onTap;
  final String img;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Material(
            color: Colors.white,
            shadowColor: Colors.grey,
            elevation: 1,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 350,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xffD9D9D9)),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 12,
                    bottom: 12,
                    child: Text(
                      distance,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.bold),
                                textDirection: TextDirection.rtl,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                subTitle,
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.grey),
                                textDirection: TextDirection.rtl,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                subTitle2 ?? '',
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.grey),
                                textDirection: TextDirection.rtl,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              img,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        )
      ],
    );
  }
}
