glViewport(0, 0, 800, 600);

glMatrixMode(GL_PROJECTION);
glLoadIdentity();
// 2 * atan(3 / 5) = 61.93 degrees
gluPerspective(61.93, 8.0 / 6.0,
               2.0, 20.0);

glMatrixMode(GL_MODELVIEW);
glLoadIdentity();
gluLookAt(0, 6, 8,   // viewer C
          0, 0, 0,   // look at
          0, 1, 0);  // up vector U
