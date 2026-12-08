import 'package:flutter/material.dart';

class LessonRow extends StatelessWidget {
  final String title;
  final String duration;
  final bool locked;
  final VoidCallback onTap;

  const LessonRow({
    super.key,
    required this.title,
    required this.duration,
    required this.locked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF7000);
    const ink = Color(0xFF292929);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 45, right: 28),
        child: SizedBox(
          height: 62,
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: locked ? Colors.transparent : Colors.white,
                  boxShadow: locked
                      ? null
                      : const [
                          BoxShadow(
                            color: Color(0x0B000000),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ],
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  size: 21,
                  color: locked ? const Color(0xFFFFDFCC) : orange,
                ),
              ),
              const SizedBox(width: 21),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: locked ? const Color(0xFFDADADA) : ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '$duration min',
                      style: TextStyle(
                        fontSize: 12,
                        color: locked
                            ? const Color(0xFFEAEAEA)
                            : const Color(0xFFB0B0B0),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 24,
                color: locked ? const Color(0xFFFFDFCC) : orange,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
