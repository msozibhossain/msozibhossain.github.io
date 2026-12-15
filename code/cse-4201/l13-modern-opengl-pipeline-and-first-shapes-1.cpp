void onClick(GLFWwindow* w, int button,
             int action, int mods) {
    if (action == GLFW_PRESS) {
        double x, y;
        glfwGetCursorPos(w, &x, &y);
        handleClick(x, y);
    }
}
// in main()
glfwSetMouseButtonCallback(win, onClick);
while (!glfwWindowShouldClose(win)) {
    drawScene();
    glfwSwapBuffers(win);
    glfwPollEvents();
}
