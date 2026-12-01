import gleam/int
import gleam/list
import gleam/order.{type Order}

pub fn part1(input: String) -> Int {
  use #(_, a), #(_, b) <- run(parse(input))
  int.compare(b, a)
}

pub fn part2(input: String) -> Int {
  use #(_, a), #(_, b) <- run(parse(input))
  int.compare(a, b)
}

pub fn run(
  ids: List(Int),
  sorter: fn(#(Int, Int), #(Int, Int)) -> Order,
) -> Int {
  list.sort(ids, int.compare)
  |> list.fold([], group)
  |> list.sort(sorter)
  |> list.take(3)
  |> list.fold(1, fn(r, v) { r * v.0 })
}

fn group(ids: List(#(Int, Int)), a: Int) -> List(#(Int, Int)) {
  case ids {
    [] -> [#(a, 1)]
    [#(b, n), ..rs] if a != b -> [#(a, 1), #(b, n), ..rs]
    [#(b, n), ..rs] -> [#(b, n + 1), ..rs]
  }
}

pub fn parse(input: String) -> List(Int) {
  parse_loop(input, 0, [])
}

fn parse_loop(input: String, id: Int, ids: List(Int)) -> List(Int) {
  case input {
    "0" <> rs -> parse_loop(rs, id * 10 + 0, ids)
    "1" <> rs -> parse_loop(rs, id * 10 + 1, ids)
    "2" <> rs -> parse_loop(rs, id * 10 + 2, ids)
    "3" <> rs -> parse_loop(rs, id * 10 + 3, ids)
    "4" <> rs -> parse_loop(rs, id * 10 + 4, ids)
    "5" <> rs -> parse_loop(rs, id * 10 + 5, ids)
    "6" <> rs -> parse_loop(rs, id * 10 + 6, ids)
    "7" <> rs -> parse_loop(rs, id * 10 + 7, ids)
    "8" <> rs -> parse_loop(rs, id * 10 + 8, ids)
    "9" <> rs -> parse_loop(rs, id * 10 + 9, ids)
    "\n" <> rs -> parse_loop(rs, 0, [id, ..ids])
    _ -> ids
  }
}
