void boundaryFill(int x, int y,
                  int fill, int border) {
    int c = getPixel(x, y);
    if (c == border || c == fill) return;
    setPixel(x, y, fill);
    boundaryFill(x + 1, y, fill, border);
    boundaryFill(x - 1, y, fill, border);
    boundaryFill(x, y + 1, fill, border);
    boundaryFill(x, y - 1, fill, border);
}

void floodFill(int x, int y, int fill, int old) {
    if (getPixel(x, y) != old) return;
    setPixel(x, y, fill);
    floodFill(x + 1, y, fill, old);
    floodFill(x - 1, y, fill, old);
    floodFill(x, y + 1, fill, old);
    floodFill(x, y - 1, fill, old);
}
