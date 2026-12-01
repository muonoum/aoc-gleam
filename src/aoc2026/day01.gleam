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

fn group(ids: List(#(Int, Int)), id1: Int) -> List(#(Int, Int)) {
  case ids {
    [] -> [#(id1, 1)]
    [#(id2, count), ..rest] if id1 != id2 -> [#(id1, 1), #(id2, count), ..rest]
    [#(id2, count), ..rest] -> [#(id2, count + 1), ..rest]
  }
}

pub fn parse(input: String) -> List(Int) {
  parse_loop(input, 0, [])
}

fn parse_loop(input: String, id: Int, ids: List(Int)) -> List(Int) {
  case input {
    "0" <> rest -> parse_loop(rest, id * 10 + 0, ids)
    "1" <> rest -> parse_loop(rest, id * 10 + 1, ids)
    "2" <> rest -> parse_loop(rest, id * 10 + 2, ids)
    "3" <> rest -> parse_loop(rest, id * 10 + 3, ids)
    "4" <> rest -> parse_loop(rest, id * 10 + 4, ids)
    "5" <> rest -> parse_loop(rest, id * 10 + 5, ids)
    "6" <> rest -> parse_loop(rest, id * 10 + 6, ids)
    "7" <> rest -> parse_loop(rest, id * 10 + 7, ids)
    "8" <> rest -> parse_loop(rest, id * 10 + 8, ids)
    "9" <> rest -> parse_loop(rest, id * 10 + 9, ids)
    "\n" <> rest -> parse_loop(rest, 0, [id, ..ids])
    _ -> ids
  }
}
