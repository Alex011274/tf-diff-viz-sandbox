# 1,500 updates that share one tag change, 120 replaces, 60 destroys, 100 creates.
resource "terraform_data" "item" {
  count = 1500
  input = { name = "item-${count.index}", tag = "new", note = join("", [for i in range(120) : "y"]) }
}

resource "null_resource" "node" {
  count    = 120
  triggers = { image = "new" }
}

resource "random_id" "extra" {
  count       = 100
  byte_length = 4
}
