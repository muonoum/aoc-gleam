import gleam/bool
import gleam/set.{type Set}
import lib/int/v2.{type V2, V2}

pub fn part1(trees: Set(V2)) -> Int {
  set.size({
    use set, v1 <- set.fold(trees, set.new())
    use set, v2 <- set.fold(trees, set)
    let #(dx, dy) = #(v2.x - v1.x, v2.y - v1.y)
    use <- bool.guard(dy != 0 || dx == 0, set)
    let #(v3, v4) = #(V2(v1.x, v1.y + dx), V2(v2.x, v2.y + dx))
    use <- bool.guard(!set.contains(trees, v3) || !set.contains(trees, v4), set)
    set.insert(set, set.from_list([v1, v2, v3, v4]))
  })
}

pub fn part2(trees: Set(V2)) -> Int {
  set.size({
    use set, v1 <- set.fold(trees, set.new())
    use set, v2 <- set.fold(trees, set)
    use <- bool.guard(v1 == v2, set)
    let #(dx, dy) = #(v2.x - v1.x, v2.y - v1.y)
    let #(v3, v4) = #(V2(v1.x + dy, v1.y - dx), V2(v2.x + dy, v2.y - dx))
    use <- bool.guard(!set.contains(trees, v3) || !set.contains(trees, v4), set)
    set.insert(set, set.from_list([v1, v2, v3, v4]))
  })
}

pub fn parse(input: String) -> Set(V2) {
  parse_loop(input, 0, 0, set.new())
}

fn parse_loop(input: String, x: Int, y: Int, trees: Set(V2)) -> Set(V2) {
  case input {
    "#" <> rest -> parse_loop(rest, x + 1, y, set.insert(trees, V2(x, y)))
    "." <> rest -> parse_loop(rest, x + 1, y, trees)
    "\n" <> rest -> parse_loop(rest, 0, y + 1, trees)
    _ -> trees
  }
}
