import 'package:antinote_app/data/protos/tasks.pb.dart';
import 'package:antinote_app/data/src/tasks/tasks.dart';
import 'package:antinote_app/ui/utils/src/context.dart';
import 'package:flutter/widgets.dart';
import 'package:protobuf/protobuf.dart';

final class const ForegroundTaskManager() {
  static const instance = ForegroundTaskManager();

  Future<TaskResponse> runTask<P extends GeneratedMessage>(
    BuildContext context, {
    required RegisteredTask<dynamic, P> task,
    required P? params,
    Duration? timeout = const .new(seconds: 10),
  }) {
    assert(
      context.mounted,
      'Tried to run a task through an unmounted context.',
    );

    assert(
      context.ar.accountPicked,
      'Tried to run a task without having a picked account.',
    );

    return RegisteredTask.executeTask(
      accountUid: context.ar.curAccountUid!,
      registry: context.ar,
      l10n: context.l10n,
      task: task,
      parameters: params,
      timeout: timeout,
    );
  }
}
