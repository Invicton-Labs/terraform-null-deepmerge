run "merges_more_than_1024_inputs" {
  command = plan

  variables {
    maps = concat(
      [{ value = "first", keep = true }],
      [for _ in range(1023) : {}],
      [{ value = "last" }],
    )
  }

  assert {
    condition     = output.merged == { value = "last", keep = true }
    error_message = "The 1,025th input must be merged with the highest precedence."
  }
}

run "allows_100_nested_objects_below_the_root" {
  command = plan

  variables {
    maps = [
      jsondecode(format("%s{\"leaf\":true}%s",
        join("", [for _ in range(100) : "{\"level\":"]),
        join("", [for _ in range(100) : "}"]),
      )),
    ]
  }

  assert {
    condition     = output.merged == var.maps[0]
    error_message = "The complete object at the depth limit must be preserved."
  }
}

run "rejects_101_nested_objects_even_if_merged_with_an_empty_object" {
  command = plan

  variables {
    maps = [
      jsondecode(format("%s{}%s",
        join("", [for _ in range(101) : "{\"level\":"]),
        join("", [for _ in range(101) : "}"]),
      )),
      { level = {} },
    ]
  }

  expect_failures = [output.merged]
}

run "merges_leaves_at_100_levels_deep" {
  command = plan

  variables {
    maps = [
      jsondecode(format("%s{\"a\":1,\"b\":1}%s",
        join("", [for _ in range(100) : "{\"level\":"]),
        join("", [for _ in range(100) : "}"]),
      )),
      jsondecode(format("%s{\"b\":2,\"c\":3}%s",
        join("", [for _ in range(100) : "{\"level\":"]),
        join("", [for _ in range(100) : "}"]),
      )),
    ]
  }

  assert {
    condition = output.merged == jsondecode(format("%s{\"a\":1,\"b\":2,\"c\":3}%s",
      join("", [for _ in range(100) : "{\"level\":"]),
      join("", [for _ in range(100) : "}"]),
    ))
    error_message = "Leaves at the deepest supported level must merge with later inputs taking precedence."
  }
}

run "merges_siblings_at_every_level_of_a_100_level_map" {
  command = plan

  variables {
    maps = [
      jsondecode(format("%s{}%s",
        join("", [for i in range(100) : "{\"s\":${i},\"shared\":\"first\",\"level\":"]),
        join("", [for _ in range(100) : "}"]),
      )),
      jsondecode(format("%s{}%s",
        join("", [for i in range(100) : "{\"t\":${i},\"shared\":\"second\",\"level\":"]),
        join("", [for _ in range(100) : "}"]),
      )),
    ]
  }

  assert {
    condition = output.merged == jsondecode(format("%s{}%s",
      join("", [for i in range(100) : "{\"s\":${i},\"t\":${i},\"shared\":\"second\",\"level\":"]),
      join("", [for _ in range(100) : "}"]),
    ))
    error_message = "Siblings at every level of a 100-level map must merge independently."
  }
}

run "rejects_a_map_leaf_conflict_at_level_100" {
  command = plan

  variables {
    maps = [
      jsondecode(format("%s{\"x\":\"leaf\"}%s",
        join("", [for _ in range(99) : "{\"level\":"]),
        join("", [for _ in range(99) : "}"]),
      )),
      jsondecode(format("%s{\"x\":{\"y\":1}}%s",
        join("", [for _ in range(99) : "{\"level\":"]),
        join("", [for _ in range(99) : "}"]),
      )),
    ]
  }

  expect_failures = [output.merged]
}
