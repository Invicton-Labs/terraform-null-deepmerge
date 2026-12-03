variable "maps" {
  description = "A list of maps or objects to merge in increasing precedence."
  type        = any

  validation {
    condition     = can(concat(var.maps, [])) ? alltrue([for input in var.maps : can(keys(input))]) : false
    error_message = "The `maps` variable must be a list or tuple of non-null maps or objects."
  }
}
