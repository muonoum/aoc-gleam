import aoc2019/day01
import aoc2019/day02
import aoc2019/day03
import runner_v2.{day, run, year}

pub fn main() {
  year(2019)
  |> day(01, day01.parse, day01.part1, day01.part2)
  |> day(02, day02.parse, day02.part1, day02.part2)
  |> day(03, day03.parse, day03.part1, day03.part2)
  |> run
}
