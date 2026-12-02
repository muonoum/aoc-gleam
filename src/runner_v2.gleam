import argv
import birdie
import gleam/bool
import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/string
import simplifile

pub type Parser(v) =
  fn(String) -> v

pub type Part(v) =
  fn(v) -> Int

pub type Day(v) =
  #(Parser(v), Part(v), Part(v))

pub type Mode {
  Checked
  Unchecked
  Example(String)
}

@external(erlang, "timer", "tc")
fn time(fun: fn() -> a) -> #(Int, a)

pub fn run(year: Int, days: List(#(Int, Day(v)))) -> Nil {
  let days = dict.from_list(days)

  case argv.load().arguments {
    [day] -> run_day(days, year, day, Unchecked)
    [day, "--example", path] -> run_day(days, year, day, Example(path))
    [day, "--check"] -> run_day(days, year, day, Checked)
    _else -> panic as "arguments"
  }
}

fn get_path(year: Int, day: String, mode: Mode) -> String {
  case mode {
    Example(path) -> path

    _else ->
      "data/inputs"
      <> { "/" <> int.to_string(year) }
      <> { "/" <> "day" }
      <> { day <> ".txt" }
  }
}

fn run_day(days: Dict(Int, Day(v)), year: Int, day: String, mode: Mode) -> Nil {
  let day = string.pad_start(day, 2, "0")
  let path = get_path(year, day, mode)
  use timestamp, part1, part2 <- do(days, year, day, path)
  use <- bool.guard(mode != Checked, Nil)
  birdie.snap(part1 <> ", " <> part2, timestamp)
}

fn do(
  days: Dict(Int, Day(v)),
  year: Int,
  day: String,
  path: String,
  handler: fn(String, String, String) -> a,
) -> Nil {
  let timestamp = int.to_string(year) <> "-" <> day
  let assert Ok(day) = int.parse(day) as "parse day"
  let assert Ok(#(parser, part1, part2)) = dict.get(days, day) as "get day"

  let assert Ok(input) = simplifile.read(path) as "read input"
  let #(value, parser_time) = run_parser(parser, input)
  let #(result1, time1) = run_part(part1, value)
  let #(result2, time2) = run_part(part2, value)

  handler(timestamp, result1, result2)

  io.println({
    let parse = format_time(parser_time)
    let time1 = format_time(time1) <> "/" <> format_time(parser_time + time1)
    let time2 = format_time(time2) <> "/" <> format_time(parser_time + time2)
    let part1 = result1 <> " " <> time1
    let part2 = result2 <> " " <> time2
    string.join([timestamp, parse, part1, part2], " ")
  })
}

fn run_parser(parser: Parser(v), input: String) -> #(v, Int) {
  let #(time, result) = time(fn() { parser(input) })
  #(result, time)
}

fn run_part(part: Part(v), input: v) -> #(String, Int) {
  let #(time, result) = time(fn() { part(input) })
  #(int.to_string(result), time)
}

fn format_time(time: Int) -> String {
  case time {
    n if n >= 10_000 -> int.to_string(time / 1000) <> "ms"
    _else -> int.to_string(time) <> "µs"
  }
}
