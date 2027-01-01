# The marker is made up. It is read from a file so that no log line of a
# workflow has to name it: marker.txt is what the workflows grep for.
locals {
  password = sensitive(trimspace(file("${path.module}/marker.txt")))
}

resource "terraform_data" "login" {
  input = { user = "app", password = local.password }
}

resource "null_resource" "nested" {
  triggers = { plain = "visible", secret = local.password }
}

resource "local_sensitive_file" "key" {
  filename = "${path.module}/out.txt"
  content  = local.password
}

output "password" {
  value     = local.password
  sensitive = true
}
