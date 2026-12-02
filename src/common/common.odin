package common

import "core:os"
import "core:fmt"

get_puzzle_input :: proc() -> []u8 {
    if len(os.args) != 2 {
        fmt.println("Pass puzzle input as arg")
        os.exit(1)
    }

    puzzle_input, read_err := os.read_entire_file(os.args[1], context.allocator)
    if read_err != nil {
        fmt.println("!-- FATAL: could not read file ", os.args[1], ":", read_err)
        os.exit(1)
    }

    return puzzle_input
}
