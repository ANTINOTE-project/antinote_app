import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/features/grades/grades_tab.dart';
import 'package:antinote_app/ui/features/home/widgets.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

class GradesWidgetSliver extends StatelessWidget {
  const GradesWidgetSliver({super.key, required this.exams});

  final List<Exam> exams;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: HomeWidget(
        icon: const Icon(HugeIconsSolid.graduateMale),
        label: Text(context.l10n.latestGrades),
        onShowMorePressed: () => context.sc.goToTab(.grades),

        child: ListWidget(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          isSliver: false,
          isColumn: true,
          gap: 0,

          items: exams,
          itemBuilder: (context, exam, _) => ExamWidget(exam: exam),
        ),
      ),
    );
  }
}
