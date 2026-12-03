run "empty_list_merges_to_an_empty_object" {
  command = plan

  variables {
    maps = []
  }

  assert {
    condition     = output.merged == {}
    error_message = "An empty list must merge to an empty object."
  }
}

run "rejects_a_null_input" {
  command = plan

  variables {
    maps = null
  }

  expect_failures = [var.maps]
}

run "rejects_an_object_instead_of_a_sequence" {
  command = plan

  variables {
    maps = { first = { value = 1 } }
  }

  expect_failures = [var.maps]
}

run "rejects_an_unordered_set_of_objects" {
  command = plan

  variables {
    maps = toset([{ value = 1 }])
  }

  expect_failures = [var.maps]
}

run "rejects_a_null_element" {
  command = plan

  variables {
    maps = [{ value = 1 }, null]
  }

  expect_failures = [var.maps]
}

run "rejects_a_heterogeneous_tuple_element" {
  command = plan

  variables {
    maps = [[{ count = 1 }, { enabled = true }]]
  }

  expect_failures = [var.maps]
}
