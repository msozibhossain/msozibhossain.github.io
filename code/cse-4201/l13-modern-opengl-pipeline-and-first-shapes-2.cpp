float v[] = {  // x, y, z,   r, g, b
  -0.5f, -0.5f, 0.0f,  1.0f, 0.0f, 0.0f,
   0.5f, -0.5f, 0.0f,  0.0f, 1.0f, 0.0f,
   0.0f,  0.5f, 0.0f,  0.0f, 0.0f, 1.0f };
unsigned int vao, vbo;
glGenVertexArrays(1, &vao);
glGenBuffers(1, &vbo);
glBindVertexArray(vao);
glBindBuffer(GL_ARRAY_BUFFER, vbo);
glBufferData(GL_ARRAY_BUFFER, sizeof v, v, GL_STATIC_DRAW);
glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 24, (void*)0);
glEnableVertexAttribArray(0);
glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 24, (void*)12);
glEnableVertexAttribArray(1);
