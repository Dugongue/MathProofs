// Intrinsic statement of the 3x2 classification: non-rigid iff (i) or (ii) or (iii).
bool predNonrigid() {
  for (int B = 1; B < 8; B++) if (__builtin_popcount(B) >= 2 && permDictOn(B)) return true;  // (i)
  if (!closedOnto(7)) return false;
  for (int a = 0; a < 3; a++) for (int i = 0; i < 2; i++) {
    bool e0 = true, e1 = true;
    for (int x = 0; x < 3; x++) for (int y = 0; y < 3; y++) {
      int bi = (i == 0) ? x : y; bool isA = f(x, y) == a;
      if (isA != (bi == a)) e0 = false;
      if (isA != (bi != a)) e1 = false;
    }
    if (e1) return true;  // (ii)
    if (!e0) continue;
    int C[2], nc = 0; for (int x = 0; x < 3; x++) if (x != a) C[nc++] = x;
    auto g = [&](int s, int x) { return (i == 0) ? f(x, s) : f(s, x); };
    auto isConst = [&](int s) { return g(s, C[0]) == g(s, C[1]); };
    if (isConst(a)) return true;                                                    // (iii-a)
    if (isConst(C[0]) && isConst(C[1]) && g(C[0], C[0]) == g(C[1], C[0])) return true;  // (iii-b)
    if (isConst(C[0]) != isConst(C[1])) {                                           // (iii-c)
      for (int x : C) if (g(x, x) == x) return true;
    }
  }
  return false;
}
