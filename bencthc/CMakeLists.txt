add_executable(bencthc
    src/main.c
    src/lexer.c
    src/parser.c
    src/codeGenerator.c
    src/symbols.c
    src/error.c
)

target_include_directories(bencthc PRIVATE include)

target_link_libraries(bencthc PRIVATE
    bencth_options
    bencth::bencth
)

install(TARGETS bencthc RUNTIME DESTINATION bin)