# The first resource plans, the second fails while planning.
resource "random_id" "ok" {
  byte_length = 4
}

resource "null_resource" "bad" {
  lifecycle {
    precondition {
      condition     = length(path.module) > 1000
      error_message = "Fails on purpose."
    }
  }
}
