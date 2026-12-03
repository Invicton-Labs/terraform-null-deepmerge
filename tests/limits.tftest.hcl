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
