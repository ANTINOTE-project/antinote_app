part of '../widget.dart';

final class const GradesWidget()
    extends WidgetDescriptor<List<Exam>, WidgetArgument, WidgetParameter> {
  @override
  String get id => 'latest_grades';

  @override
  int get version => 1;

  @override
  Map<int, WidgetUpgradeTask> get upgradeTasks => {};

  @override
  get arguments => [];

  @override
  List<HomePageRequest> requiredUntilCompute(
    RemoteSession session,
    HomePageCache cache,
    WidgetArguments args,
  ) {
    const request = GradesHomePageRequest();

    if (cache.hasGrades() || !request.checkIfAvailable(session)) {
      return [];
    }

    return [request];
  }

  @override
  FutureOr<List<Exam>?> computeValue(
    RemoteSession session,
    HomePageCache cache,
    WidgetArguments args,
  ) {
    final exams = cache.grades()..sort((a, b) => b.date.compareTo(a.date));

    if (exams.isEmpty) return null;

    return exams.toList(growable: false);
  }

  @override
  Widget buildSliver(
    BuildContext context,
    HomePageWidgetState state,
    List<Exam> value,
  ) => GradesWidgetSliver(exams: value);
}
