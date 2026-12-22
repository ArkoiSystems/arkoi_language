### --- Project Initialization and Configuration --- ###
cmake_minimum_required(VERSION 4.2)   # Require CMake 4.2 or later
project(arkoi_language VERSION 0.1.0)

# Use C++26 and enforce it
set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_SCAN_FOR_MODULES OFF)

# Reflection is needed, and an older compiler would only fail with an unknown flag or confusing errors
if(NOT CMAKE_CXX_COMPILER_ID STREQUAL "GNU" OR CMAKE_CXX_COMPILER_VERSION VERSION_LESS 16)
    message(FATAL_ERROR
            "GCC 16 or newer is required, but the compiler is ${CMAKE_CXX_COMPILER_ID} ${CMAKE_CXX_COMPILER_VERSION}. "
            "Configure with 'cmake --preset debug --fresh', or select it with -DCMAKE_CXX_COMPILER=g++-16.")
endif()

# Option to enable/disable testing:
option(BUILD_TESTING "Enable testing" ON)
# Option to enable/disable executable:
option(BUILD_EXECUTABLE "Create executable" ON)
# Option to update all the snapshots
option(UPDATE_SNAPSHOTS "Regenerate snapshot tests" OFF)
# The checks that slow down the compiler are only enabled by default for debug builds
if(CMAKE_BUILD_TYPE STREQUAL "Debug")
    set(ENABLE_DEBUG_CHECKS_DEFAULT ON)
else()
    set(ENABLE_DEBUG_CHECKS_DEFAULT OFF)
endif()
# Option to enable/disable the sanitizers
option(ENABLE_SANITIZERS "Build with the address, undefined behavior and leak sanitizers" ${ENABLE_DEBUG_CHECKS_DEFAULT})
# Option to enable/disable the IL verifier
option(ENABLE_IL_VERIFIER "Verify the IL after generating it and after every pass" ${ENABLE_DEBUG_CHECKS_DEFAULT})

# Add some flags to ensure consistency
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -Werror -Wpedantic -Wswitch -Wno-maybe-uninitialized")
if(ENABLE_SANITIZERS)
    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fsanitize=address,undefined,leak")
endif()

# These are only used for our own targets, as other projects (e.g. GoogleTest) don't compile with them
set(PROJECT_WARNINGS
        -Wshadow
        -Wconversion
        -Wsign-conversion
        -Wold-style-cast
        -Wuseless-cast
        -Wcast-align
        -Wnon-virtual-dtor
        -Woverloaded-virtual
        -Wnull-dereference
        -Wduplicated-cond
        -Wduplicated-branches
        -Wlogical-op
        -Wredundant-decls
        -Wextra-semi
        -Wformat=2)

### --- CMake Modules for Installation and Fetching --- ###
include(GNUInstallDirs) # Define standard install directories (lib, include, etc.)
include(FetchContent)   # For downloading and using external dependencies


### --- Define Library Target --- ##

# Create the main library, which the executable and the tests share. It's static, as only the executable gets installed
add_library(${PROJECT_NAME} STATIC
        src/arkoi_language/front/token.cpp
        src/arkoi_language/front/scanner.cpp
        src/arkoi_language/front/parser.cpp
        src/arkoi_language/ast/nodes.cpp
        src/arkoi_language/ast/tree_view.cpp
        src/arkoi_language/sem/calling_convention.cpp
        src/arkoi_language/sem/name_resolver.cpp
        src/arkoi_language/sem/symbol.cpp
        src/arkoi_language/sem/numeric_literal.cpp
        src/arkoi_language/sem/type_resolver.cpp
        src/arkoi_language/sem/type.cpp
        src/arkoi_language/il/instruction.cpp
        src/arkoi_language/il/generator.cpp
        src/arkoi_language/il/cfg_view.cpp
        src/arkoi_language/il/analyses.cpp
        src/arkoi_language/il/operand.cpp
        src/arkoi_language/il/cfg.cpp
        src/arkoi_language/il/ssa.cpp
        src/arkoi_language/il/verifier.cpp
        src/arkoi_language/opt/pass.cpp
        src/arkoi_language/opt/copy_propagation.cpp
        src/arkoi_language/opt/constant_folding.cpp
        src/arkoi_language/opt/constant_propagation.cpp
        src/arkoi_language/opt/dead_code_elimination.cpp
        src/arkoi_language/opt/return_checker.cpp
        src/arkoi_language/opt/simplify_cfg.cpp
        src/arkoi_language/x86_64/assembly.cpp
        src/arkoi_language/x86_64/allocator.cpp
        src/arkoi_language/x86_64/calling_convention.cpp
        src/arkoi_language/x86_64/resolver.cpp
        src/arkoi_language/x86_64/operand.cpp
        src/arkoi_language/x86_64/generator.cpp
        src/arkoi_language/utils/diagnostics.cpp
        src/arkoi_language/utils/driver.cpp
        src/arkoi_language/utils/size.cpp
        src/pretty_diagnostics/pretty_diagnostics.cpp
)
# Create an alias for the library
add_library(${PROJECT_NAME}::${PROJECT_NAME} ALIAS ${PROJECT_NAME})

# The public headers use reflection through pretty_diagnostics
target_compile_features(${PROJECT_NAME} PUBLIC cxx_std_26)
target_compile_options(${PROJECT_NAME} PUBLIC -freflection)
target_compile_options(${PROJECT_NAME} PRIVATE ${PROJECT_WARNINGS})
# The warnings are only for our own code
set_source_files_properties(src/pretty_diagnostics/pretty_diagnostics.cpp PROPERTIES COMPILE_OPTIONS -w)

if(ENABLE_IL_VERIFIER)
    target_compile_definitions(${PROJECT_NAME} PRIVATE ENABLE_IL_VERIFIER)
endif()

target_include_directories(${PROJECT_NAME} PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)


### --- Define Executable Target --- ###

if(BUILD_EXECUTABLE)
    set(EXECUTABLE_NAME arkoi)

    # Create the main executable from the main source file
    add_executable(${PROJECT_NAME}_app src/main.cpp)
    # Link the library with the application
    target_link_libraries(${PROJECT_NAME}_app PRIVATE ${PROJECT_NAME})
    # Includes the headers to the application
    target_include_directories(${PROJECT_NAME}_app PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/include)
    target_compile_options(${PROJECT_NAME}_app PRIVATE ${PROJECT_WARNINGS})
    target_compile_definitions(${PROJECT_NAME}_app PRIVATE
            EXECUTABLE_NAME="${EXECUTABLE_NAME}"
            PROJECT_VERSION="${PROJECT_VERSION}")
    set_target_properties(${PROJECT_NAME}_app PROPERTIES OUTPUT_NAME ${EXECUTABLE_NAME})
endif()


### --- Install Rules --- ###

# The component lets `cmake --install` select the compiler with `--component compiler`, while it installs everything
# without one.
if(BUILD_EXECUTABLE)
    install(TARGETS ${PROJECT_NAME}_app RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR} COMPONENT compiler)
endif()


### --- Unit Testing Setup --- ###

if(BUILD_TESTING)
    # Enable testing framework
    enable_testing()
    # Adds the test directory to the build
    add_subdirectory(tests)
endif()
