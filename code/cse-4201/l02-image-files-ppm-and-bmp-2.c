double d = (re1 - re0) / w;
for (int j = 0; j < h; j++)
  for (int i = 0; i < w; i++) {
    double zr = re0 + i * d;
    double zi = im0 + (h - 1 - j) * d;
    double a = 0, b = 0;
    int n = 0;
    while (a*a + b*b <= 4.0 && n < N) {
      double t = a*a - b*b + zr;
      b = 2*a*b + zi;
      a = t;
      n++;
    }
    int in = a*a + b*b <= 4.0;
    byte g = in ? 0 : 1 + 254 * n / N;
    byte *p = rgb + 3 * (j * w + i);
    p[0] = p[1] = p[2] = g;
  }
