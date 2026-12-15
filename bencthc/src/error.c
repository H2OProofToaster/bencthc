//
// Created by nick on 12/11/26.
//

#include "error.h"
#include "../../libc/include/syscall.h"
#include "string.h"

void compilerError(const char* phase, const char* error, const char* file, const int line, const char* suggestion) {

    //fd 2 for stderr
    b_syscall_write(2, "Encountered an error during ", b_strlen("Encountered an error during "));
    b_syscall_write(2, phase, b_strlen(phase));
    b_syscall_write(2, ". ", b_strlen(". "));
    b_syscall_write(2, error, b_strlen(error));
    b_syscall_write(2, " in file ", b_strlen("in file "));
    b_syscall_write(2, file, b_strlen(file));
    b_syscall_write(2, " in line ", b_strlen("in line "));
    b_syscall_write(2, b_intToString(line), b_strlen(line));
    b_syscall_write(2, ". Suggested fix: ", b_strlen(". Suggested fix: "));
    b_syscall_write(2, suggestion, b_strlen(suggestion));
}