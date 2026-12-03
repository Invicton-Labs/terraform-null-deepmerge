locals {
  // If no maps are passed in, we have to provide a default empty map for this module to work with
  input_maps = concat(var.maps, length(var.maps) > 0 ? [] : [{}])
  // Find the greatest depth through the maps
  greatest_depth = max(concat([1], [
    for mod in local.modules :
    concat([
      for input in mod :
      [
        for f in input.fields :
        length(f["path"])
      ]
    ]...)
  ]...)...)

  // For each input map, convert it to a single-level map with a unique key for every nested value
  fields_json = [
    for i, _ in local.input_maps :
    merge([
      for j in range(0, local.greatest_depth) :
      {
        for f in local.modules[j][i].fields :
        f.key => f
      }
    ]...)
  ]

  // Check all inputs, not just the winning value, for map/non-map conflicts.
  field_kinds = {
    for field in flatten([for fields in local.fields_json : values(fields)]) :
    field.key => field.is_final...
  }

  conflicting_paths = [
    for path, kinds in local.field_kinds : path
    if anytrue(kinds) && !alltrue(kinds)
  ]

  merged_map = merge(local.fields_json...)

  // Split the merged fields into segments for each depth
  merged_fields_by_depth = {
    for depth in range(0, local.greatest_depth) :
    depth => {
      for key in keys(local.merged_map) :
      key => local.merged_map[key]
      if length(local.merged_map[key].path) == depth + 1
    }
  }
  // The lowest level of the re-assembled map is special and not part of the auto-generated depth.tf file
  m0 = {
    for field in local.merged_fields_by_depth[0] :
    field.path[0] => { final_val = field.value, sub_val = lookup(local.m1, field.key, null) }[field.is_final ? "final_val" : "sub_val"]
  }
}

// Use this from a DIFFERENT terraform project to generate a new file with a different max depth
/*
resource "local_file" "depth" {
    content     = templatefile("${path.module}/../deepmerge/depth.tmpl", {max_depth = 100})
    filename = "${path.module}/../deepmerge/depth.tf"
}
*/
