resource "null_resource" "x" {
  triggers = { v = file("${path.module}/does-not-exist") }
}
