#include <stdio.h>
#include "raylib.h"
#define PROJECT_NAME "MFGGamblersJam"
#define WINDOW_WIDTH 640
#define WINDOW_HEIGHT 360
#define CENTER_WIDTH WINDOW_WIDTH / 2
#define CENTER_HEIGHT WINDOW_HEIGHT / 2

int main() {
	InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, PROJECT_NAME);
	while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(RAYWHITE);
		DrawRectangle(CENTER_WIDTH - 100, CENTER_HEIGHT - 100, 200, 200, RED);
        EndDrawing();
	} CloseWindow();
	return 0;
}
