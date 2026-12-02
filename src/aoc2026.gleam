import aoc2026/day01
import runner_v2

pub fn main() {
  runner_v2.run(2026, [
    #(01, #(day01.parse, day01.part1, day01.part2)),
  ])
}
