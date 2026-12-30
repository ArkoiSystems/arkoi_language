### --- Fetch and Setup GoogleTest --- ###
FetchContent_Declare(
        googletest
        URL https://github.com/google/googletest/releases/download/v1.17.0/googletest-1.17.0.tar.gz
        DOWNLOAD_EXTRACT_TIMESTAMP TRUE)

# Disable GoogleTest installation
set(INSTALL_GTEST OFF CACHE BOOL "Disable GoogleTest install")
# For Windows: Prevent overriding the parent project's compiler/linker settings
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)

# Download and make GoogleTest available
FetchContent_MakeAvailable(googletest)
# Enable GoogleTest integration (like gtest_discover_tests)
include(GoogleTest)


### --- Unit Testing Setup --- ###

# Collect all test source files
file(GLOB_RECURSE TEST_SOURCES CONFIGURE_DEPENDS *.cpp)
# or use this for only specific sources:
# set(TEST_SOURCES ...)

# The tests of the command line, C interop and the examples run the real compiler
if(NOT BUILD_EXECUTABLE)
    list(FILTER TEST_SOURCES EXCLUDE REGEX "(e2e/test_(cli|c_interop|examples|stops)|support/command_line)\\.cpp$")
endif()

# Define test executable
add_executable(${PROJECT_NAME}_tests ${TEST_SOURCES})
# Link the test binary with the main library and GoogleTest
target_link_libraries(${PROJECT_NAME}_tests PRIVATE ${PROJECT_NAME} gtest_main gtest gmock)
# The tests use the same warnings as the compiler
target_compile_options(${PROJECT_NAME}_tests PRIVATE ${PROJECT_WARNINGS})
# The tests include their support code from here, such as "support/analyze.hpp"
target_include_directories(${PROJECT_NAME}_tests PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
# Add the paths of the tests and the examples as definitions
target_compile_definitions(${PROJECT_NAME}_tests PRIVATE TEST_PATH="${PROJECT_SOURCE_DIR}/tests"
                                                         EXAMPLE_PATH="${PROJECT_SOURCE_DIR}/example")
# The tests of the command line need the path of the compiler, which must be built before they run
if(BUILD_EXECUTABLE)
    add_dependencies(${PROJECT_NAME}_tests ${PROJECT_NAME}_app)
    target_compile_definitions(${PROJECT_NAME}_tests PRIVATE COMPILER_PATH="$<TARGET_FILE:${PROJECT_NAME}_app>")
endif()
# When snapshots should get updated, pass it as a definition
if(UPDATE_SNAPSHOTS)
    target_compile_definitions(${PROJECT_NAME}_tests PRIVATE UPDATE_SNAPSHOTS)
endif()
# The programs, snapshots and examples are registered as tests when linking, thus relink whenever one is added or
# removed. The list is only rewritten when it changes, so editing a file doesn't relink, as it is read when the test runs.
set(TEST_FILE_LIST ${CMAKE_CURRENT_BINARY_DIR}/test_files.txt)
file(GLOB_RECURSE TEST_FILES CONFIGURE_DEPENDS arkoi_language/*.ark ${PROJECT_SOURCE_DIR}/example/*.ark)
file(CONFIGURE OUTPUT ${TEST_FILE_LIST} CONTENT "${TEST_FILES}" @ONLY)
set_property(TARGET ${PROJECT_NAME}_tests APPEND PROPERTY LINK_DEPENDS ${TEST_FILE_LIST})
# Automatically discover and register tests with CTest, where parameterized tests keep their own name (e.g. simple_O1)
gtest_discover_tests(${PROJECT_NAME}_tests NO_PRETTY_VALUES)