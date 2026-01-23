resource "random_pet" "my_pet" {
  prefix    = var.random_pet_prefix
  separator = var.random_pet_separator
  length    = var.random_pet_length
}

resource "local_file" "my_pet" {
  filename = var.var_filename

  # Create content using the random_pet id only once
  content  = var.var_content

  lifecycle {
    prevent_destroy = true    # Never delete the file
    ignore_changes  = [content]  # Never replace the file if content changes
  }
}
