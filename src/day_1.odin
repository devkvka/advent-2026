package main

import "core:fmt"
import "core:bytes"
import "core:slice"
import "core:strconv"

import "common"

main :: proc() {
    puzzle_input := common.get_puzzle_input()

    id_bytes := bytes.split(puzzle_input, {'\n'})

    ids: [dynamic]int
    defer delete(ids)

    for id in id_bytes {
        num, ok := strconv.parse_int(string(id))
        if !ok do continue
        append(&ids, num)
    }

    id_counts: map[int]int
    defer delete(id_counts)

    for id in ids {
        id_counts[id] += 1
    }

    counts, eerr := slice.map_entries(id_counts)
    if eerr != nil {
        fmt.println("!-- FATAL: allocator error:", eerr)
        return
    }

    slice.sort_by(counts, proc(a, b: slice.Map_Entry(int, int)) -> bool {
        if a.value != b.value {
            return a.value > b.value
        }
        return a.key < b.key
    })

    fmt.println("PART 1:")
    fmt.println("top ids:", counts[:3])
    fmt.println("result:", counts[0].key * counts[1].key * counts[2].key)

    fmt.println()

    fmt.println("PART 2:")
    l := len(counts)-3
    fmt.println("bottom ids:", counts[l:])
    fmt.println("result:", counts[l].key * counts[l+1].key * counts[l+2].key)
}
