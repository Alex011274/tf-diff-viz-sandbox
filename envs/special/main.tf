resource "null_resource" "odd" {
  for_each = toset(jsondecode(file("${path.module}/../../special-keys.json")))
  triggers = { text = "new ${each.key}" }
}

resource "terraform_data" "odd" {
  for_each = toset(jsondecode(file("${path.module}/../../special-keys.json")))
  input    = { (each.key) = each.key }
}
