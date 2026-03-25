extension ListX<T> on List<T> {
  List<T> takeSafe(int count) => length <= count ? this : sublist(0, count);
}
