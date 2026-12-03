import gleam/int
import gleam/list
import lib/read

pub fn part1(input: List(Int)) -> Int {
  int.sum(list.map(input, fuel1))
}

pub fn part2(input: List(Int)) -> Int {
  int.sum(list.map(input, fuel2(_, 0)))
}

fn fuel1(mass) {
  mass / 3 - 2
}

fn fuel2(mass, total) {
  case fuel1(mass) {
    v if v <= 0 -> total
    v -> fuel2(v, total + v)
  }
}

pub fn parse(input: String) -> List(Int) {
  list.filter_map(read.lines(input), int.parse)
}
