cmake_minimum_required(VERSION 3.18)
project(nostalgia C)

set(GAME_SRC ${CMAKE_CURRENT_SOURCE_DIR}/../../../../../src)          # <repo>/src
set(GLUE_DIR ${ANDROID_NDK}/sources/android/native_app_glue)           # ships with the NDK

file(GLOB GAME_FILES ${GAME_SRC}/*.c)
list(FILTER GAME_FILES EXCLUDE REGEX "plat_x11\\.c$")                  # the Linux backend

add_library(native_app_glue STATIC ${GLUE_DIR}/android_native_app_glue.c)
target_include_directories(native_app_glue PUBLIC ${GLUE_DIR})

add_library(nostalgia SHARED ${GAME_FILES})
target_include_directories(nostalgia PRIVATE ${GAME_SRC})
target_compile_definitions(nostalgia PRIVATE NOST_ANDROID=1 _GNU_SOURCE)
target_compile_options(nostalgia PRIVATE -O2 -Wall)
set_target_properties(nostalgia PROPERTIES C_STANDARD 11 C_EXTENSIONS ON LINK_FLAGS "-u ANativeActivity_onCreate")
target_link_libraries(nostalgia native_app_glue android log z m)
