String normalizeLatexDelimiters(String input) {
  return input
      .replaceAll(r'\(', r'$')
      .replaceAll(r'\)', r'$')
      .replaceAll(r'\[', r'$$')
      .replaceAll(r'\]', r'$$');
}
