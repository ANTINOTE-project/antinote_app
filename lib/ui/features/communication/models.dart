import 'package:antinote_api/antinote_api.dart';

enum CommunicationType {
  discussion(pageId: DiscussionPageAccessor.pageId),
  news(pageId: NewsPageAccessor.pageId),
  poll(pageId: NewsPageAccessor.pageId);

  final int pageId;

  const CommunicationType({required this.pageId});
}

final class CommunicationFilter {
  final Set<CommunicationType> allowedTypes;

  const CommunicationFilter({required this.allowedTypes});

  static const defaultFilter = CommunicationFilter(
    allowedTypes: {.discussion, .news},
  );
}

sealed class CommunicationThreadPreview({
  required final String? title,
  required final String? category,
  required final DateTime publishDate,
  required final CommunicationType commType,
  required final String authorName,
  required final String visualId,

  required final bool read,
  required final bool hasAttachment,
});

final class InformationThreadPreview({
  required super.title,
  required super.category,
  required super.publishDate,
  required super.commType,
  required super.authorName,
  required super.visualId,

  required super.read,
  required super.hasAttachment,

  required final NewsDisplayMode mode,
}) extends CommunicationThreadPreview;

final class DiscussionThreadPreview({
  required super.title,
  required super.category,
  required super.publishDate,
  required super.commType,
  required super.authorName,
  required super.visualId,

  required super.read,
  required super.hasAttachment,
}) extends CommunicationThreadPreview;

String _normalize(String input) {
  const from = 'àâäçéèêëîïôöùûüÿ';
  const to = 'aaaceeeeiioouuuy';

  var result = input.toLowerCase();
  for (var i = 0; i < from.length; i++) {
    result = result.replaceAll(from[i], to[i]);
  }
  return result;
}

extension ThreadSearch on List<CommunicationThreadPreview> {
  List<CommunicationThreadPreview> search({
    required String query,
    required Set<CommunicationType> types,
    required bool unreadOnly,
  }) {
    final words = _normalize(query).split(' ').where((w) => w.isNotEmpty);

    return where((thread) {
      if (unreadOnly && thread.read) return false;
      if (types.isNotEmpty && !types.contains(thread.commType)) return false;

      final text = _normalize(
        [thread.title, thread.category, thread.authorName].nonNulls.join(' '),
      );

      return words.every(text.contains);
    }).toList(growable: false);
  }
}
