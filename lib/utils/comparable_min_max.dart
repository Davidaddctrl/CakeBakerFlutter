T min<T extends Comparable<T>>(T a, T b) =>
    a.compareTo(b) <= 0 ? a : b;

T max<T extends Comparable<T>>(T a, T b) =>
    a.compareTo(b) >= 0 ? a : b;
