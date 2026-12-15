unsigned int prog = glCreateProgram();
glAttachShader(prog, make(GL_VERTEX_SHADER, vs));
glAttachShader(prog, make(GL_FRAGMENT_SHADER, fs));
glLinkProgram(prog);

while (!glfwWindowShouldClose(win)) {
    glClearColor(0.1f, 0.1f, 0.1f, 1.0f);
    glClear(GL_COLOR_BUFFER_BIT);
    glUseProgram(prog);
    glBindVertexArray(vao);
    glDrawArrays(GL_TRIANGLES, 0, 3);
    glfwSwapBuffers(win);
    glfwPollEvents();
}
