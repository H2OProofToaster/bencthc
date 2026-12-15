enable_language(ASM)

add_library(bencth_c STATIC
        src/stdlib.c
        src/string.c

        src/syscalls/close.s
        src/syscalls/exit.s
        src/syscalls/fstat.s
        src/syscalls/lseek.s
        src/syscalls/mmap.s
        src/syscalls/munmap.s
        src/syscalls/open.s
        src/syscalls/read.s
        src/syscalls/write.s
)

add_library(c::c ALIAS bencth_c)

set_target_properties(bencth_c PROPERTIES OUTPUT_NAME c)

target_include_directories(bencth_c PUBLIC include)

# -ffreestanding assumes no standard library
# -nostdinc doesn't search system directories for headers
# -fno-stack-protector removes buffer guards
# -fno-tree-loop-distribute-patterns doesn't auto-replace loops with libc functions
target_compile_options(bencth_c PUBLIC
        -ffreestanding
        -nostdinc
)

target_compile_options(bencth_c PRIVATE
        -fno-stack-protector
        -fno-tree-loop-distribute-patterns
)

# -nostdlib doesn't implicitly link against libc
# -static prevents dynamic linking
target_link_options(bencth_c PUBLIC
        -nostdlib
        -static
)

target_link_libraries(bencth_c PUBLIC bencth_start)

add_library(bencth_start OBJECT ${PROJECT_SOURCE_DIR}/runtime/b_crt.s)