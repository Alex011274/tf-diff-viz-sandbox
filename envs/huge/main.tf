# 4,000 creates with long non-ASCII addresses: one line per change is already
# over 1 MiB, so every output has to fall back to the summary format.
resource "terraform_data" "doc" {
  for_each = toset([for i in range(4000) : "${i}-${join("", [for j in range(18) : "документ"])}"])
  input    = { text = join("", [for j in range(40) : "приклад "]) }
}
