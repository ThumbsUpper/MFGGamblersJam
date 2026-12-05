PROJECT_NAME = game
SRC = src/main.c
EMSDK_ENV = ~/emsdk/emsdk/emsdk_env.sh
RAYLIB_PATH = 3rdParty/raylib/src
WEB_BUILD_DIR = web

CC_NATIVE = gcc
CFLAGS_NATIVE = -Wall -std=c99 -O2 $(shell pkg-config --cflags raylib)
LDFLAGS_NATIVE = $(shell pkg-config --libs raylib) -lm

CFLAGS_WEB = -Wall -std=c99 -D_DEFAULT_SOURCE -Wno-missing-braces -O2 -I. -I$(RAYLIB_PATH) -DPLATFORM_WEB
EMFLAGS = -s USE_GLFW=3 \
          -s ASYNCIFY \
          -s TOTAL_MEMORY=67108864 \
          -s FORCE_FILESYSTEM=1 \
          --shell-file $(RAYLIB_PATH)/minshell.html

all: $(PROJECT_NAME)

$(PROJECT_NAME): $(SRC)
	$(CC_NATIVE) -o $@ $(SRC) $(CFLAGS_NATIVE) $(LDFLAGS_NATIVE)

.PHONY: web
web:
	@bash -c ' \
		source $(EMSDK_ENV) && \
		if [ ! -f $(RAYLIB_PATH)/libraylib.web.a ]; then \
			echo "Building raylib for WebAssembly..." && \
			$(MAKE) -C $(RAYLIB_PATH) PLATFORM=PLATFORM_WEB -B; \
		fi && \
		mkdir -p $(WEB_BUILD_DIR) && \
		emcc -o $(WEB_BUILD_DIR)/index.html $(SRC) $(CFLAGS_WEB) $(RAYLIB_PATH)/libraylib.web.a $(EMFLAGS) \
	'
zip: clean web
	(cd $(WEB_BUILD_DIR) && zip -r ../$(PROJECT_NAME).zip .)
webrun: web
	firefox http://localhost:8000
	python3 -m http.server --directory $(WEB_BUILD_DIR) 8000
clean:
	rm -rf $(PROJECT_NAME).zip $(PROJECT_NAME) $(WEB_BUILD_DIR)