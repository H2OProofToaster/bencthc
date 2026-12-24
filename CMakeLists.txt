cmake_minimum_required(VERSION 3.28.3)
project(bencthc VERSION 89.2.0 LANGUAGES C)

# fetch libc if building not from workspace root
if(NOT TARGET c::c)
    include(FetchContent)
    FetchContent_Declare(blibc
            GIT_REPOSITORY https://github.com/H2OProofToaster/blibc.git
            GIT_TAG v89.1.0-alpha.1)
    FetchContent_MakeAvailable(blibc)
endif()

# don't do this when building from workspace root
if(PROJECT_IS_TOP_LEVEL)
    enable_testing()
endif()

add_executable(bencthc
        src/main.c
        src/lexer.c
        src/parser.c
        src/codeGenerator.c
        src/symbols.c
        src/error.c
)

target_include_directories(bencthc PRIVATE include)

target_link_libraries(bencthc PRIVATE bencth_options bencth::bencth) # comes with all the compile options