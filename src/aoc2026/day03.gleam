import gleam/bool
import gleam/list
import gleam/set
import lib.{deconstruct}
import lib/function.{return}
import lib/int/v2.{type V2, V2}

pub fn part1(trees: List(V2)) -> Int {
  set.size({
    let check = set.from_list(trees)
    use set, v1, v2 <- fold_rest(trees, set.new())
    let #(dx, dy) = #(v2.x - v1.x, v2.y - v1.y)
    use <- bool.guard(dy != 0 || dx == 0, set)
    let #(v3, v4) = #(V2(v1.x, v1.y + dx), V2(v2.x, v2.y + dx))
    use <- bool.guard(!set.contains(check, v3) || !set.contains(check, v4), set)
    set.insert(set, set.from_list([v1, v2, v3, v4]))
  })
}

pub fn part2(trees: List(V2)) -> Int {
  set.size({
    let check = set.from_list(trees)
    use set, v1, v2 <- fold_rest(trees, set.new())
    use <- bool.guard(v1 == v2, set)
    let #(dx, dy) = #(v2.x - v1.x, v2.y - v1.y)
    let #(v3, v4) = #(V2(v1.x + dy, v1.y - dx), V2(v2.x + dy, v2.y - dx))
    use <- bool.guard(!set.contains(check, v3) || !set.contains(check, v4), set)
    set.insert(set, set.from_list([v1, v2, v3, v4]))
  })
}

pub fn parse(input: String) -> List(V2) {
  parse_loop(input, 0, 0, [])
}

fn parse_loop(input: String, x: Int, y: Int, trees: List(V2)) -> List(V2) {
  case input {
    "#" <> rest -> parse_loop(rest, x + 1, y, [V2(x, y), ..trees])
    "." <> rest -> parse_loop(rest, x + 1, y, trees)
    "\n" <> rest -> parse_loop(rest, 0, y + 1, trees)
    _ -> trees
  }
}

fn fold_rest(vs: List(a), r: b, f: fn(b, a, a) -> b) -> b {
  use v, vs <- deconstruct(vs, or: r)
  use <- return(fold_rest(vs, _, f))
  use r, next <- list.fold(vs, r)
  f(r, v, next)
}
