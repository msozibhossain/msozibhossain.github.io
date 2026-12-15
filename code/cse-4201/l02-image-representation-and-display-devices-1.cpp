// a grey ramp, direct coding
for (int x = 0; x < 256; x++) {
    int rgb[3] = {x, x, x};
    for (int y = 0; y < 50; y++)
        setPixel(x, y, rgb);
}

// the same with a lookup table
for (int i = 0; i < 256; i++) {
    int rgb[3] = {i, i, i};
    setEntry(i, rgb);
}
for (int x = 0; x < 256; x++)
    for (int y = 0; y < 50; y++)
        setPixel(x, y, x);
