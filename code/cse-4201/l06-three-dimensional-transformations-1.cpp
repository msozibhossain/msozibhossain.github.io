glm::mat4 M(1.0f);   // identity
M = glm::translate(M, glm::vec3(1, 2, 3));
M = glm::rotate(M, glm::radians(90.0f),
                glm::vec3(0, 1, 0));
M = glm::scale(M, glm::vec3(2.0f));
glUniformMatrix4fv(
    glGetUniformLocation(prog, "model"),
    1, GL_FALSE, glm::value_ptr(M));

// vertex shader
uniform mat4 model;
void main() {
    gl_Position = model * vec4(aPos, 1.0);
}
