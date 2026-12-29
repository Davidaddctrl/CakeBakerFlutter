extension ExactSeconds on Duration {
  double get inSecondsExact {
    return inMicroseconds.toDouble() / 1_000_000.0;
  }
}

