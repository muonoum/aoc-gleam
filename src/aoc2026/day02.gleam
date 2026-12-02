import gleam/int
import gleam/list
import gleam/pair
import gleam/result

pub fn part1(program: List(Int)) -> Int {
  pair.second(run(program))
}

pub fn part2(program: List(Int)) -> Int {
  pair.second(run(list.sort(program, int.compare)))
}

fn run(program: List(Int)) -> #(Int, Int) {
  use #(waypoint, steps), instruction <- list.fold(program, #(0, 0))

  case result.unwrap(int.modulo(waypoint - instruction, 6), 0) {
    0 -> #(instruction, steps + 6)
    v -> #(instruction, steps + v)
  }
}

pub fn parse(input: String) -> List(Int) {
  parse_loop(input, [])
}

fn parse_loop(input: String, steps: List(Int)) -> List(Int) {
  case input {
    "r" <> rest -> parse_loop(rest, [0, ..steps])
    "o" <> rest -> parse_loop(rest, [5, ..steps])
    "y" <> rest -> parse_loop(rest, [4, ..steps])
    "g" <> rest -> parse_loop(rest, [3, ..steps])
    "b" <> rest -> parse_loop(rest, [2, ..steps])
    "v" <> rest -> parse_loop(rest, [1, ..steps])
    "\n" -> list.reverse(steps)
    _else -> panic
  }
}
