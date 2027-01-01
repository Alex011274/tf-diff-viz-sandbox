resource "null_resource" "same" {
  triggers = { image = "same" }
}
