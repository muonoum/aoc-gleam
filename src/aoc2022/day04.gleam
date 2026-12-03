import gleam/int
import gleam/list
import gleam/set.{type Set}
import lib/read

pub fn part1(input: List(#(Set(Int), Set(Int)))) -> Int {
  list.length({
    use #(a, b) <- list.filter(input)
    let common = set.intersection(a, b)
    common == a || common == b
  })
}

pub fn part2(input: List(#(Set(Int), Set(Int)))) -> Int {
  list.length({
    use #(a, b) <- list.filter(input)
    set.size(set.intersection(a, b)) != 0
  })
}

pub fn parse(input: String) -> List(#(Set(Int), Set(Int))) {
  use line <- list.map(read.lines(input))

  let assert [[a, b], [c, d]] =
    read.fields(line, ",")
    |> list.map(read.integers(_, "-"))

  let first = set.from_list(int.range(a, b + 1, [], list.prepend))
  let second = set.from_list(int.range(c, d + 1, [], list.prepend))
  #(first, second)
}
