#include <stdio.h>
#include <stdlib.h>

#include <glad/gl.h>
#include <GLFW/glfw3.h>

void error_callback(int error, const char* description)
{
    fprintf(stderr, "Hmph Baka. There's an error hmf\nError: %s\n", description);
}

static void key_callback(GLFWwindow* window, int key, int scancode, int action, int mods)
{
    if (key == GLFW_KEY_ESCAPE && action == GLFW_PRESS)
        glfwSetWindowShouldClose(window, GLFW_TRUE);
}

int main() {
  glfwSetErrorCallback(error_callback);
  glfwInit();

  // glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
  // glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
  // glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);
  GLFWwindow* window = glfwCreateWindow(640, 480, "Purrl", NULL, NULL);
  glfwMakeContextCurrent(window);
  
  glfwSetKeyCallback(window, key_callback);

  int version = gladLoadGL(glfwGetProcAddress);
  printf("GL %d.%d\n", GLAD_VERSION_MAJOR(version), GLAD_VERSION_MINOR(version));


  while (!glfwWindowShouldClose(window))
  {
      glfwPollEvents();

      glClearColor(0.7f, 0.9f, 0.1f, 0.5f);
      glClear(GL_COLOR_BUFFER_BIT);

      glfwSwapBuffers(window);
  }

  glfwDestroyWindow(window);

  glfwTerminate();
  return EXIT_SUCCESS;
}
