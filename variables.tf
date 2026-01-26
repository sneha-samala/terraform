variable "pet_filename" {
  description = "This is where the pet file will be created"
  type        = string
  default     = "pets.txt"
}

variable "pet_content" {
  description = "Content to be written into pet file"
  type        = string
  default     = "I love my pet named"
}

variable "random_pet_prefix" {
  description = "Prefix for the random pet name"
  type        = string
  default     = "MR"
}

variable "random_pet_separator" {
  description = "Separator used in the random pet name"
  type        = string
  default     = "."
}

variable "random_pet_length" {
  description = "Number of words in the random pet name"
  type        = number
  default     = 1
}
