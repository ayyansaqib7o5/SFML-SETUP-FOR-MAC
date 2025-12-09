#!/usr/bin/env bash
set -euo pipefail

# Try to detect Homebrew prefix (macOS)
if command -v brew >/dev/null 2>&1 ; then
  BREW_PREFIX="$(brew --prefix)"
else
  BREW_PREFIX="/opt/homebrew"
fi

SFML_VERSION=${SFML_VERSION:-3.0.2}
SFML_PATH=${SFML_PATH:-"${BREW_PREFIX}/Cellar/sfml/${SFML_VERSION}"}
SFML_INCLUDE=${SFML_PATH}/include
SFML_LIB=${SFML_PATH}/lib

echo "Using SFML_PATH=${SFML_PATH}"

mkdir -p bin

CXX=${CXX:-clang++}
CXXFLAGS=${CXXFLAGS:-"-std=c++17 -g -Wall -Wextra -I${SFML_INCLUDE}"}
LDFLAGS=${LDFLAGS:-"-L${SFML_LIB} -lsfml-graphics -lsfml-window -lsfml-system"}

echo "${CXX} ${CXXFLAGS} src/main.cpp -o bin/app ${LDFLAGS}"
${CXX} ${CXXFLAGS} src/main.cpp -o bin/app ${LDFLAGS}
echo "Built bin/app"
