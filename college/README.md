# College examples

Classic computer-science programs — the kind you meet in a first or second
programming course — written in Stenopos. Each is self-contained and runs on the
shipped toolchain.

| File | Concept |
|------|---------|
| [`fibonacci.sten`](fibonacci.sten) | iteration, recursion, and memoization (with `int64` for the big terms) |
| [`sieve.sten`](sieve.sten) | Sieve of Eratosthenes over a `List[bool]` |
| [`quicksort.sten`](quicksort.sten) | in-place quicksort (Lomuto partition, recursion) |
| [`towers_of_hanoi.sten`](towers_of_hanoi.sten) | the classic recursion exercise |
| [`linked_list.sten`](linked_list.sten) | a singly linked list via an index arena (no raw pointers needed) |
| [`hash_map.sten`](hash_map.sten) | a hash map by hand — open addressing with linear probing |

```bash
stenopos run fibonacci.sten
```

A note on style: a function parameter borrows its argument, so a helper that
calls `.set()` or `.push()` on a `List` parameter updates the caller's list in
place. Such a parameter is declared `mut` and the call says `mut` too
(`sort_in_place(mut xs)`); these examples either do that or return new data.
