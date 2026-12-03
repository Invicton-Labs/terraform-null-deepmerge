run "rejects_map_scalar_map_sequences" {
  command = plan

  variables {
    maps = [
      {
        root = { stale = { child = 1 } }
        settings = {
          nested = { stale = true }
          keep   = { enabled = true }
        }
      },
      {
        root     = false
        settings = { nested = null }
      },
      {
        root     = { fresh = { first = 2 } }
        settings = { nested = {} }
      },
      {
        root = { fresh = { second = 3 } }
      },
    ]
  }

  expect_failures = [output.merged]
}

run "rejects_map_then_scalar" {
  command = plan

  variables {
    maps = [{ value = { child = true } }, { value = false }]
  }

  expect_failures = [output.merged]
}

run "rejects_scalar_then_map" {
  command = plan

  variables {
    maps = [{ value = "scalar" }, { value = {} }]
  }

  expect_failures = [output.merged]
}

run "rejects_nested_map_then_null" {
  command = plan

  variables {
    maps = [{ outer = { value = {} } }, { outer = { value = null } }]
  }

  expect_failures = [output.merged]
}

run "rejects_nested_null_then_map" {
  command = plan

  variables {
    maps = [{ outer = { value = null } }, { outer = { value = {} } }]
  }

  expect_failures = [output.merged]
}

run "rejects_map_then_list" {
  command = plan

  variables {
    maps = [{ value = {} }, { value = [] }]
  }

  expect_failures = [output.merged]
}

run "rejects_list_then_map" {
  command = plan

  variables {
    maps = [{ value = [] }, { value = {} }]
  }

  expect_failures = [output.merged]
}

run "leaves_replace_and_empty_objects_preserve_children" {
  command = plan

  variables {
    maps = [
      {
        list  = [{ original = true }, { keep = false }]
        clear = "previous value"
        keep  = tomap({ count = 2 })
      },
      {
        list  = [{ replacement = true }]
        clear = null
        keep  = {}
        empty = {}
      },
    ]
  }

  assert {
    condition = output.merged == {
      list  = [{ replacement = true }]
      clear = null
      keep  = { count = 2 }
      empty = {}
    }
    error_message = "Lists and null must replace earlier values; empty objects must merge normally: ${jsonencode(output.merged)}"
  }
}

run "literal_keys_do_not_collide_with_nested_paths" {
  command = plan

  variables {
    maps = [
      {
        "a.b" = { keep = true }
        a = {
          b = { stale = true }
        }
      },
      {
        "a.b" = { "" = "empty key" }
        a     = { b = { "quote\"" = "literal key" } }
      },
    ]
  }

  assert {
    condition = output.merged == {
      "a.b" = { keep = true, "" = "empty key" }
      a     = { b = { stale = true, "quote\"" = "literal key" } }
    }
    error_message = "A nested path must not collide with a literal dotted key: ${jsonencode(output.merged)}"
  }
}
