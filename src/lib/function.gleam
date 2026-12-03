pub fn identity(value: v) -> v {
  value
}

pub fn apply(f: fn(a) -> b, v: a) -> b {
  f(v)
}

pub fn compose(a: fn(a) -> b, b: fn(b) -> c) -> fn(a) -> c {
  fn(v) { b(a(v)) }
}

pub fn return(wrap: fn(a) -> b, body: fn() -> a) -> b {
  wrap(body())
}
