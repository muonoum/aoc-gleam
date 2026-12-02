import argv
import birdie
import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/string
import simplifile

pub opaque type Runner {
  Runner(year: Int, days: Dict(Int, fn(String) -> Run))
}

type Run {
  Run(parse_time: Int, result1: Int, time1: Int, result2: Int, time2: Int)
}

pub fn year(year) -> Runner {
  Runner(year:, days: dict.new())
}

pub fn day(
  runner: Runner,
  day: Int,
  parse: fn(String) -> input,
  part1: fn(input) -> Int,
  part2: fn(input) -> Int,
) -> Runner {
  let run = fn(input: String) -> Run {
    let #(parse_time, input) = measure(fn() { parse(input) })
    let #(time1, result1) = measure(fn() { part1(input) })
    let #(time2, result2) = measure(fn() { part2(input) })
    Run(parse_time:, result1:, time1:, result2:, time2:)
  }

  Runner(..runner, days: dict.insert(runner.days, day, run))
}

pub fn run(runner: Runner) {
  case argv.load().arguments {
    [day] -> run_day(runner, day, get_path(runner.year, day), checked: False)
    [day, "--example", path] -> run_day(runner, day, path, checked: False)

    [day, "--check"] ->
      run_day(runner, day, get_path(runner.year, day), checked: True)

    _else -> panic as "arguments"
  }
}

fn get_path(year: Int, day: String) -> String {
  "data/inputs" <> "/" <> int.to_string(year) <> "/" <> "day" <> day <> ".txt"
}

fn run_day(
  runner: Runner,
  day: String,
  path: String,
  checked checked: Bool,
) -> Nil {
  let day = string.pad_start(day, 2, "0")
  let timestamp = int.to_string(runner.year) <> "-" <> day
  let assert Ok(day) = int.parse(day) as "parse day"
  let assert Ok(run) = dict.get(runner.days, day) as "get day"
  let assert Ok(input) = simplifile.read(path) as "read input"
  let Run(parse_time:, result1:, time1:, result2:, time2:) = run(input)

  case checked {
    False -> Nil

    True ->
      birdie.snap(
        int.to_string(result1) <> ", " <> int.to_string(result2),
        timestamp,
      )
  }

  io.println({
    let parse = format_time(parse_time)
    let time1 = format_time(time1) <> "/" <> format_time(parse_time + time1)
    let time2 = format_time(time2) <> "/" <> format_time(parse_time + time2)
    let part1 = int.to_string(result1) <> " " <> time1
    let part2 = int.to_string(result2) <> " " <> time2
    string.join([timestamp, parse, part1, part2], " ")
  })
}

@external(erlang, "timer", "tc")
fn measure(fun: fn() -> a) -> #(Int, a)

fn format_time(time: Int) -> String {
  case time {
    n if n >= 10_000 -> int.to_string(time / 1000) <> "ms"
    _else -> int.to_string(time) <> "µs"
  }
}
