import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../shared/themes/theme_provider.dart';import '../../../data/models/course_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewDialog extends ConsumerWidget {
  final List<QuestionResultModel> questionResults;
  final List<QuestionModel> questions;
  final BloomTheme t;

  const ReviewDialog({
    super.key,
    required this.questionResults,
    required this.questions,
    required this.t,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) => Dialog(
    backgroundColor: t.bgSurface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular((24).w),
    ),
    child: Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
        maxWidth: MediaQuery.of(context).size.width * 0.9,
      ),
      padding: EdgeInsets.all((20).w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text(
                'Lihat Jawaban',
                style: GoogleFonts.nunito(
                  color: t.textPrimary,
                  fontSize: (18).sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              Semantics(
                button: true,
                label: 'Tutup',
                child: Bounceable(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.close_rounded,
                    color: t.mutedText,
                    size: (22).w,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: (12).w),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: questionResults.length,
              separatorBuilder: (_, __) =>
                  SizedBox(height: (8).w),
              itemBuilder: (_, i) {
                final qr = questionResults[i];
                final q = questions.firstWhere(
                  (qq) => qq.id == qr.questionId,
                  orElse: () => QuestionModel(
                    id: qr.questionId,
                    text: 'Soal #$i',
                    type: 'choice',
                    points: 10,
                  ),
                );
                return Container(
                  padding: EdgeInsets.all((14).w),
                  decoration: BoxDecoration(
                    color: qr.isCorrect
                        ? t.success.withValues(alpha: 0.08)
                        : t.error.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular((14).w),
                    border: Border.all(
                      width: (1).w,
                      color: qr.isCorrect
                          ? t.success.withValues(alpha: 0.3)
                          : t.error.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            qr.isCorrect
                                ? Icons.check_circle_rounded
                                : Icons.cancel_rounded,
                            color: qr.isCorrect ? t.success : t.error,
                            size: (18).w,
                          ),
                          SizedBox(width: (8).w),
                          Text(
                            'Soal ${i + 1}',
                            style: GoogleFonts.nunito(
                              color: t.textPrimary,
                              fontSize: (14).sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: (6).w),
                      Text(
                        q.text,
                        style: GoogleFonts.nunito(
                          color: t.textPrimary,
                          fontSize: (13).sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: (10).w),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Skor: ${qr.score}/${qr.maxScore}',
                            style: GoogleFonts.nunito(
                              color: qr.isCorrect ? t.success : t.error,
                              fontSize: (13).sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}