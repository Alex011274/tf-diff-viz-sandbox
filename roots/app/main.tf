# terraform.tfstate next to this file is made up by gen.py.
resource "null_resource" "web" {
  triggers = { image = "new" }
}

resource "terraform_data" "config" {
  input = { size = "large", team = "a" }
}

resource "random_pet" "name" {}

resource "local_file" "motd" {
  filename = "${path.module}/motd.txt"
  content  = "hello\n"
}

output "pet" {
  value = random_pet.name.id
}

module "shared" {
  source = "../../modules/shared"
}
