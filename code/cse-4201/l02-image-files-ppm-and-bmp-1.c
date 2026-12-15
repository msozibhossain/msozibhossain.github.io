typedef unsigned char byte;
int write_ppm(const char *name, int w, int h,
              const byte *rgb) {
    FILE *f = fopen(name, "wb");
    if (!f) return 0;
    fprintf(f, "P6\n%d %d\n255\n", w, h);
    size_t n = (size_t)3 * w * h;
    int ok = fwrite(rgb, 1, n, f) == n;
    return fclose(f) == 0 && ok;
}
