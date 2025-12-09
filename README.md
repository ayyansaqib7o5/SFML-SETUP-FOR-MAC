# SFML Setup Example (macOS)

This is a small SFML C++ project configured to work with both SFML 3.x and SFML 2.x.

Prerequisites
- macOS
- C++ compiler (clang++ or g++) with C++17 support
- Homebrew (recommended for SFML installation)
- SFML 3.x or 2.x (installed via Homebrew or system package manager)

Install SFML via Homebrew (recommended):

```bash
brew install sfml
```

Build with make (recommended):

```bash
make
./bin/app
```

Build with CMake:

```bash
mkdir -p build
cd build
cmake ..
cmake --build .
./bin/Sfml_setup
```

Build quick using the helper script:

```bash
./build.sh
./bin/app
```

If your SFML headers or libs aren't found, try setting SFML_PATH before building:

```bash
export SFML_PATH=$(brew --prefix)/Cellar/sfml/3.0.2
make
```

VSCode Debugging
- Use the `Run` menu and choose `Launch App` (this expects the built binary to be at `bin/app`).
- The `tasks.json` contains a `Build (Make)` task which runs `make`.

Notes
- This repo supports SFML 2.x and 3.x. The `src/main.cpp` contains preprocessor guards to compile with both.
- If using Apple Silicon (M1/M2), the Homebrew prefix is `/opt/homebrew` by default.
