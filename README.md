# Deepmerge

This module takes a list or tuple of non-null Terraform maps or objects and returns their deep merge in `merged`. Inputs are processed from left to right, with later inputs taking precedence.

- If both values at a key are maps or objects, their keys are merged recursively. An empty object does not clear an existing object.
- A key path must not contain a map or object in one input and a non-map value in another. Such conflicts fail regardless of input order, including conflicts with an empty object, a list, or `null`. The error identifies conflicting paths as JSON arrays of keys.
- When all values at a key path are non-maps, later values replace earlier ones, including lists, sets, and `null`. Lists are not traversed. `null` is kept as a value, not used to delete a key.
- An empty list or tuple returns `{}`.
- Each input can contain up to 100 nested map/object levels below its root. Deeper maps are rejected even if a later input has an empty object at that path.

The module flattens each input using full key paths, resolves precedence, and then rebuilds the nested object.

## Usage
```
locals {
  map1 = {
    key1-1 = {
      key1-1-1 = "value1-1-1"
      key1-1-2 = "value1-1-2"
      key1-1-3 = {
        key1-1-3-1 = "value1-1-3-1"
        key1-1-3-2 = "value1-1-3-2"
      }
    }
    key1-2 = {}
    key1-3 = "value1-3"
  }

  map2 = {
    key1-1 = {
      key1-1-1 = "value1-1-1(overwrite)"
      key1-1-3 = {
        key1-1-3-2 = "value1-1-3-2(overwrite)"
        key1-1-3-3 = {
          key1-1-3-3-1 = "value1-1-3-3-1"
        }
      }
      key1-1-4 = "value1-1-4"
    }
    key1-2 = {
      key1-2-1 = "value1-2-1"
      key1-2-2 = "value1-2-2"
      key1-2-3 = {
        key1-2-3-1 = "value1-2-3-1"
      }
    }
    key1-3 = "value1-3(overwrite)"
  }

  map3 = {
    key1-3 = "value1-3(double-overwrite)"
    key1-2 = {
      key1-2-3 = {
        key1-2-3-2 = "value1-2-3-2"
      }
    }
  }
}

module "deepmerge" {
  source  = "Invicton-Labs/deepmerge/null"
  maps = [
    local.map1,
    local.map2,
    local.map3
  ]
}

output "merged" {
  description = "The merged map."
  value       = module.deepmerge.merged
}

```

Output:
```
merged = {
  "key1-1" = {
    "key1-1-1" = "value1-1-1(overwrite)"
    "key1-1-2" = "value1-1-2"
    "key1-1-3" = {
      "key1-1-3-1" = "value1-1-3-1"
      "key1-1-3-2" = "value1-1-3-2(overwrite)"
      "key1-1-3-3" = {
        "key1-1-3-3-1" = "value1-1-3-3-1"
      }
    }
    "key1-1-4" = "value1-1-4"
  }
  "key1-2" = {
    "key1-2-1" = "value1-2-1"
    "key1-2-2" = "value1-2-2"
    "key1-2-3" = {
      "key1-2-3-1" = "value1-2-3-1"
      "key1-2-3-2" = "value1-2-3-2"
    }
  }
  "key1-3" = "value1-3(double-overwrite)"
}
```

## Tests

Run `terraform init` and `terraform test` from the module directory with Terraform 1.10.3 or later. These tests run without provisioning infrastructure.