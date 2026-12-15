void cCurve(double x, double y, double len,
            double al, int n) {
    const double R = 3.14159265358979 / 180;
    if (n == 0) {
        line(x, y, x + len * cos(al * R),
                   y + len * sin(al * R));
        return;
    }
    len = len / sqrt(2.0);
    cCurve(x, y, len, al + 45, n - 1);
    x = x + len * cos((al + 45) * R);
    y = y + len * sin((al + 45) * R);
    cCurve(x, y, len, al - 45, n - 1);
}
