enable_language(ASM)

add_library(bencth STATIC
    src/allocator.c
    src/exit.c
    src/file.c
    src/memory.c
    src/print.c
    src/string.c
)

add_library(bencth::bencth ALIAS bencth)

target_include_directories(bencth PUBLIC include)

# -ffreestanding assumes no standard library
# -nostdinc doesn't search system directories for headers
# -fno-stack-protector removes buffer guards
# -fno-tree-loop-distribute-patterns doesn't auto-replace loops with libc functions
target_compile_options(bencth PUBLIC
        -ffreestanding
        -nostdinc
)

target_compile_options(bencth PRIVATE
        -fno-stack-protector
        -fno-tree-loop-distribute-patterns
)

# -nostdlib doesn't implicitly link against libc
# -static prevents dynamic linking
target_link_options(bencth PUBLIC
        -nostdlib
        -static
)

target_link_libraries(bencth PRIVATE bencth_options)
target_link_libraries(bencth PUBLIC c::c)