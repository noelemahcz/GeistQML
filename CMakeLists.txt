cmake_minimum_required(VERSION 3.30)

project(GeistQML VERSION 0.0.1 LANGUAGES CXX)


set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)


set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")


find_package(Qt6 6.10 CONFIG REQUIRED
    COMPONENTS
    Core
    Qml
    Quick
)
qt_standard_project_setup(REQUIRES 6.10)


add_subdirectory(GeistQML)
add_subdirectory(GeistQMLGallery)
