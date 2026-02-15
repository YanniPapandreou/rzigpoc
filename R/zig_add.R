zig_add <- function(x, y) {
  .Call("zig_add", as.numeric(x), as.numeric(y))
}
