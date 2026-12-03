output "merged" {
  description = "The merged map."
  value       = local.m0

  precondition {
    condition     = length(local.conflicting_paths) == 0
    error_message = "Cannot merge maps or objects with non-map values at the same key paths (JSON arrays of keys): ${join(", ", local.conflicting_paths)}."
  }

  precondition {
    condition = alltrue([
      for input in local.modules[length(local.modules) - 1] : length(input.remaining) == 0
    ])
    error_message = "Deepmerge supports at most ${length(local.modules) - 1} nested map or object levels below each input root."
  }
}
