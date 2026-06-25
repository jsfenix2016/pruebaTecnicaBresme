class Utils {}

String normalizeImageUrl(String? url) {
  if (url == null || url.isEmpty) return '';

  if (url.contains('placehold.co') && !url.contains('.png')) {
    final uri = Uri.parse(url);

    // Si ya tiene extensión, no tocar
    final path = uri.path;
    final hasExtension =
        path.endsWith('.png') ||
        path.endsWith('.jpg') ||
        path.endsWith('.jpeg') ||
        path.endsWith('.webp');

    if (!hasExtension) {
      return '${uri.scheme}://${uri.host}${uri.path}.png${uri.hasQuery ? '?${uri.query}' : ''}';
    }
  }

  return url;
}
