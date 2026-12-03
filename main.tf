locals {
  // Group every occurrence of each path across all inputs. Each group is in input order (see depth.tmpl).
  fields_by_key = {
    for field in local.all_fields : field.key => field...
  }

  // Check all inputs, not just the winning value, for map/non-map conflicts.
  conflicting_paths = [
    for key, fields in local.fields_by_key : key
    if anytrue([for f in fields : f.is_final]) && !alltrue([for f in fields : f.is_final])
  ]

  // The last occurrence of each path comes from the highest-precedence input.
  merged_map = {
    for key, fields in local.fields_by_key : key => fields[length(fields) - 1]
  }

  // Index the merged fields by depth (parents to rebuild) and by parent path (their children).
  merged_fields_by_depth = {
    for field in values(local.merged_map) : length(field.path) - 1 => field...
  }
  children_by_parent = {
    for field in values(local.merged_map) : jsonencode(slice(field.path, 0, length(field.path) - 1)) => field...
  }

  // The root level is rebuilt here; deeper levels are generated in depth.tf (see there for why try() is used over lookup()).
  m0 = {
    for field in try(local.children_by_parent[jsonencode([])], []) :
    field.path[0] => { final_val = field.value, sub_val = try(local.m1[field.key], null) }[field.is_final ? "final_val" : "sub_val"]
  }
}

// Use this from a DIFFERENT terraform project to generate a new file with a different max depth
/*
resource "local_file" "depth" {
    content     = templatefile("${path.module}/../deepmerge/depth.tmpl", {max_depth = 100})
    filename = "${path.module}/../deepmerge/depth.tf"
}
*/
