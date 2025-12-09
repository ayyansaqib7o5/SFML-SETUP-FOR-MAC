cmake_minimum_required(VERSION 3.16)
project(Sfml_setup)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# If the user didn't pass SFML_DIR, try to detect a Homebrew installation
if(NOT DEFINED SFML_DIR)
    if(APPLE)
        execute_process(COMMAND brew --prefix
                        OUTPUT_VARIABLE BREW_PREFIX
                        OUTPUT_STRIP_TRAILING_WHITESPACE
                        ERROR_QUIET)
        if(BREW_PREFIX)
            set(SFML_DIR "${BREW_PREFIX}/Cellar/sfml/3.0.2/lib/cmake/SFML" CACHE PATH "SFML CMake directory")
        endif()
    endif()
endif()

# Prefer SFML 3 if available, otherwise fall back to SFML 2
find_package(SFML 3 COMPONENTS Graphics Window System QUIET)
if(NOT SFML_FOUND)
    find_package(SFML 2 REQUIRED COMPONENTS graphics window system)
endif()

add_executable(${PROJECT_NAME} src/main.cpp)

if(TARGET SFML::Graphics)
    target_link_libraries(${PROJECT_NAME} PRIVATE SFML::Graphics SFML::Window SFML::System)
else()
    target_link_libraries(${PROJECT_NAME} PRIVATE ${SFML_LIBRARIES})
endif()

# Put the executable in <build>/bin/
set_target_properties(${PROJECT_NAME} PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
