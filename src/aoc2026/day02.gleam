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
  use #(waypoint, distance), instruction <- list.fold(program, #(0, 0))

  case result.unwrap(int.modulo(waypoint - instruction, 6), 0) {
    0 -> #(instruction, distance + 6)
    v -> #(instruction, distance + v)
  }
}

pub fn parse(input: String) -> List(Int) {
  parse_loop(input, [])
}

fn parse_loop(input: String, vs: List(Int)) -> List(Int) {
  case input {
    "r" <> rest -> parse_loop(rest, [0, ..vs])
    "o" <> rest -> parse_loop(rest, [5, ..vs])
    "y" <> rest -> parse_loop(rest, [4, ..vs])
    "g" <> rest -> parse_loop(rest, [3, ..vs])
    "b" <> rest -> parse_loop(rest, [2, ..vs])
    "v" <> rest -> parse_loop(rest, [1, ..vs])
    "\n" -> list.reverse(vs)
    _else -> panic
  }
}
