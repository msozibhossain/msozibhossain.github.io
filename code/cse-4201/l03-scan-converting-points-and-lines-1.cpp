const int T[8][4] = {{1,0,0,1},   {0,1,1,0},   {0,1,-1,0}, {-1,0,0,1},
                     {-1,0,0,-1}, {0,-1,-1,0}, {0,-1,1,0}, {1,0,0,-1}};
int zone(int dx, int dy) {
    if (abs(dx) >= abs(dy)) return dx >= 0 ? (dy >= 0 ? 0 : 7) : (dy >= 0 ? 3 : 4);
    return dy >= 0 ? (dx >= 0 ? 1 : 2) : (dx >= 0 ? 6 : 5);
}
void line(int x0, int y0, int x1, int y1) {
    const int* t = T[zone(x1 - x0, y1 - y0)];
    int X = t[0]*x0 + t[1]*y0,  Y = t[2]*x0 + t[3]*y0;     // to zone 0
    int X1 = t[0]*x1 + t[1]*y1, Y1 = t[2]*x1 + t[3]*y1;
    int dx = X1 - X, dy = Y1 - Y, d = 2*dy - dx;
    for (; X <= X1; X++) {
        plot(t[0]*X + t[2]*Y, t[1]*X + t[3]*Y);            // and back
        if (d >= 0) { Y++; d += 2*(dy - dx); }
        else d += 2*dy;
    }
}
