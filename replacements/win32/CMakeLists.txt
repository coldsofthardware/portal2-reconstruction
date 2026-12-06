cmake_minimum_required(VERSION 3.25)
set(CMAKE_MSVC_RUNTIME_LIBRARY MultiThreaded)
project(portal2_win32_replacements LANGUAGES C CXX)

if(NOT WIN32 OR NOT MSVC OR NOT CMAKE_SIZEOF_VOID_P EQUAL 4)
    message(FATAL_ERROR "Use a Win32 Microsoft ABI compiler (MSVC or clang-cl).")
endif()

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")

if(NOT DEFINED SPEEX105_SOURCE)
    include(FetchContent)
    FetchContent_Declare(speex105
        URL https://downloads.xiph.org/releases/speex/speex-1.0.5.tar.gz
        URL_HASH SHA256=fce83e97a795d87db84118ec45cea42691474949264e6978bc5a25482ea983b5
        DOWNLOAD_EXTRACT_TIMESTAMP TRUE)
    FetchContent_MakeAvailable(speex105)
    set(SPEEX105_SOURCE "${speex105_SOURCE_DIR}")
endif()

add_compile_definitions(_CRT_SECURE_NO_WARNINGS NOMINMAX WIN32_LEAN_AND_MEAN)
add_compile_options(\$<\$<COMPILE_LANGUAGE:CXX>:/EHsc>)
# The LLVM release available here is clang 18 while the 14.44 STL expects 19;
# the mismatch is benign for this C++20 subset.
add_compile_definitions(_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH)
if(CMAKE_CXX_COMPILER_ID MATCHES "Clang")
    add_compile_options($<$<COMPILE_LANGUAGE:C>:/clang:-Wno-deprecated-non-prototype>)
endif()

# Source list from Speex 1.0.5 libspeex/Makefile.am.
set(speex_sources
    nb_celp sb_celp lpc ltp lsp quant_lsp lsp_tables_nb gain_table gain_table_lbr
    cb_search filters bits modes vq high_lsp_tables vbr hexc_table exc_5_256_table
    exc_5_64_table exc_8_128_table exc_10_32_table exc_10_16_table exc_20_32_table
    hexc_10_32_table misc speex_header speex_callbacks math_approx stereo)
list(TRANSFORM speex_sources PREPEND "${SPEEX105_SOURCE}/libspeex/")
list(TRANSFORM speex_sources APPEND ".c")
add_library(speex105 STATIC ${speex_sources})
target_include_directories(speex105 PUBLIC "${SPEEX105_SOURCE}/include")
target_compile_definitions(speex105 PRIVATE RELEASE)

add_library(win32_files STATIC platform/files.cpp)
target_include_directories(win32_files PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}")

set(steam_sources
    steam/async.cpp steam/coordinator.cpp steam/exports.cpp steam/friends.cpp
    steam/gameserver.cpp steam/gamestats.cpp steam/interfaces.cpp steam/matchmaking.cpp steam/networking.cpp
    steam/remote.cpp steam/stats.cpp steam/stubs.cpp steam/ugc.cpp steam/workshop.cpp)
add_library(steam_objects OBJECT ${steam_sources})
target_include_directories(steam_objects PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}" steam)
add_library(steam_api SHARED $<TARGET_OBJECTS:steam_objects> steam/win32.def)
target_link_libraries(steam_api PRIVATE win32_files ws2_32)

add_library(localize SHARED localize/localize.cpp localize/text.cpp localize/win32.def)
target_include_directories(localize PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}")

add_library(vaudio_speex SHARED audio/codec.cpp audio/win32.def)
target_include_directories(vaudio_speex PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}")
target_link_libraries(vaudio_speex PRIVATE speex105)

add_library(puzzlemaker_dll SHARED puzzle/facade.cpp puzzle/p2c.cpp puzzle/win32.def)
target_link_libraries(puzzlemaker_dll PRIVATE win32_files)

include(CTest)
if(BUILD_TESTING)
    foreach(name IN ITEMS steam localize vaudio puzzle)
        add_executable(${name}_test tests/${name}_test.cpp)
        target_link_libraries(${name}_test PRIVATE win32_files)
        target_compile_options(${name}_test PRIVATE /UNDEBUG /utf-8)
    endforeach()
    target_include_directories(steam_test PRIVATE steam)
    target_sources(steam_test PRIVATE $<TARGET_OBJECTS:steam_objects>)
    target_link_libraries(steam_test PRIVATE ws2_32)
    add_test(NAME steam COMMAND steam_test $<TARGET_FILE:steam_api>)
    add_test(NAME localize COMMAND localize_test $<TARGET_FILE:localize>)
    add_test(NAME vaudio COMMAND vaudio_test $<TARGET_FILE:vaudio_speex> --decode-golden)
    add_test(NAME puzzle COMMAND puzzle_test $<TARGET_FILE:puzzlemaker_dll>)
endif()
