// Generated from depth.tmpl; regenerate instead of editing by hand.
locals {
    // Supported nesting depth below each input root.
    max_depth = 100

    // Stage 0 input: one item per input map, in input order.
    mod0toparse = [
        for input_map in var.maps:
        {
            path = [],
            value = input_map
        }
    ]
    // Stage 0: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod0 = {
        fields = flatten([
            for item in local.mod0toparse:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod0toparse:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 1: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod1 = {
        fields = flatten([
            for item in local.mod0.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod0.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 2: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod2 = {
        fields = flatten([
            for item in local.mod1.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod1.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 3: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod3 = {
        fields = flatten([
            for item in local.mod2.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod2.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 4: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod4 = {
        fields = flatten([
            for item in local.mod3.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod3.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 5: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod5 = {
        fields = flatten([
            for item in local.mod4.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod4.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 6: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod6 = {
        fields = flatten([
            for item in local.mod5.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod5.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 7: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod7 = {
        fields = flatten([
            for item in local.mod6.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod6.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 8: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod8 = {
        fields = flatten([
            for item in local.mod7.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod7.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 9: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod9 = {
        fields = flatten([
            for item in local.mod8.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod8.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 10: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod10 = {
        fields = flatten([
            for item in local.mod9.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod9.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 11: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod11 = {
        fields = flatten([
            for item in local.mod10.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod10.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 12: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod12 = {
        fields = flatten([
            for item in local.mod11.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod11.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 13: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod13 = {
        fields = flatten([
            for item in local.mod12.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod12.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 14: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod14 = {
        fields = flatten([
            for item in local.mod13.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod13.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 15: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod15 = {
        fields = flatten([
            for item in local.mod14.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod14.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 16: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod16 = {
        fields = flatten([
            for item in local.mod15.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod15.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 17: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod17 = {
        fields = flatten([
            for item in local.mod16.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod16.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 18: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod18 = {
        fields = flatten([
            for item in local.mod17.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod17.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 19: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod19 = {
        fields = flatten([
            for item in local.mod18.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod18.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 20: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod20 = {
        fields = flatten([
            for item in local.mod19.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod19.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 21: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod21 = {
        fields = flatten([
            for item in local.mod20.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod20.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 22: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod22 = {
        fields = flatten([
            for item in local.mod21.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod21.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 23: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod23 = {
        fields = flatten([
            for item in local.mod22.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod22.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 24: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod24 = {
        fields = flatten([
            for item in local.mod23.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod23.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 25: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod25 = {
        fields = flatten([
            for item in local.mod24.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod24.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 26: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod26 = {
        fields = flatten([
            for item in local.mod25.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod25.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 27: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod27 = {
        fields = flatten([
            for item in local.mod26.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod26.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 28: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod28 = {
        fields = flatten([
            for item in local.mod27.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod27.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 29: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod29 = {
        fields = flatten([
            for item in local.mod28.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod28.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 30: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod30 = {
        fields = flatten([
            for item in local.mod29.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod29.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 31: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod31 = {
        fields = flatten([
            for item in local.mod30.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod30.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 32: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod32 = {
        fields = flatten([
            for item in local.mod31.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod31.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 33: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod33 = {
        fields = flatten([
            for item in local.mod32.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod32.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 34: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod34 = {
        fields = flatten([
            for item in local.mod33.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod33.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 35: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod35 = {
        fields = flatten([
            for item in local.mod34.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod34.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 36: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod36 = {
        fields = flatten([
            for item in local.mod35.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod35.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 37: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod37 = {
        fields = flatten([
            for item in local.mod36.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod36.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 38: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod38 = {
        fields = flatten([
            for item in local.mod37.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod37.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 39: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod39 = {
        fields = flatten([
            for item in local.mod38.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod38.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 40: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod40 = {
        fields = flatten([
            for item in local.mod39.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod39.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 41: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod41 = {
        fields = flatten([
            for item in local.mod40.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod40.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 42: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod42 = {
        fields = flatten([
            for item in local.mod41.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod41.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 43: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod43 = {
        fields = flatten([
            for item in local.mod42.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod42.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 44: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod44 = {
        fields = flatten([
            for item in local.mod43.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod43.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 45: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod45 = {
        fields = flatten([
            for item in local.mod44.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod44.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 46: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod46 = {
        fields = flatten([
            for item in local.mod45.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod45.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 47: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod47 = {
        fields = flatten([
            for item in local.mod46.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod46.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 48: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod48 = {
        fields = flatten([
            for item in local.mod47.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod47.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 49: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod49 = {
        fields = flatten([
            for item in local.mod48.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod48.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 50: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod50 = {
        fields = flatten([
            for item in local.mod49.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod49.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 51: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod51 = {
        fields = flatten([
            for item in local.mod50.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod50.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 52: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod52 = {
        fields = flatten([
            for item in local.mod51.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod51.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 53: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod53 = {
        fields = flatten([
            for item in local.mod52.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod52.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 54: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod54 = {
        fields = flatten([
            for item in local.mod53.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod53.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 55: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod55 = {
        fields = flatten([
            for item in local.mod54.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod54.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 56: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod56 = {
        fields = flatten([
            for item in local.mod55.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod55.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 57: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod57 = {
        fields = flatten([
            for item in local.mod56.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod56.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 58: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod58 = {
        fields = flatten([
            for item in local.mod57.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod57.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 59: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod59 = {
        fields = flatten([
            for item in local.mod58.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod58.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 60: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod60 = {
        fields = flatten([
            for item in local.mod59.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod59.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 61: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod61 = {
        fields = flatten([
            for item in local.mod60.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod60.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 62: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod62 = {
        fields = flatten([
            for item in local.mod61.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod61.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 63: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod63 = {
        fields = flatten([
            for item in local.mod62.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod62.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 64: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod64 = {
        fields = flatten([
            for item in local.mod63.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod63.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 65: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod65 = {
        fields = flatten([
            for item in local.mod64.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod64.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 66: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod66 = {
        fields = flatten([
            for item in local.mod65.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod65.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 67: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod67 = {
        fields = flatten([
            for item in local.mod66.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod66.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 68: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod68 = {
        fields = flatten([
            for item in local.mod67.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod67.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 69: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod69 = {
        fields = flatten([
            for item in local.mod68.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod68.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 70: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod70 = {
        fields = flatten([
            for item in local.mod69.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod69.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 71: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod71 = {
        fields = flatten([
            for item in local.mod70.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod70.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 72: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod72 = {
        fields = flatten([
            for item in local.mod71.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod71.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 73: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod73 = {
        fields = flatten([
            for item in local.mod72.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod72.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 74: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod74 = {
        fields = flatten([
            for item in local.mod73.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod73.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 75: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod75 = {
        fields = flatten([
            for item in local.mod74.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod74.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 76: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod76 = {
        fields = flatten([
            for item in local.mod75.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod75.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 77: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod77 = {
        fields = flatten([
            for item in local.mod76.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod76.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 78: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod78 = {
        fields = flatten([
            for item in local.mod77.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod77.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 79: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod79 = {
        fields = flatten([
            for item in local.mod78.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod78.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 80: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod80 = {
        fields = flatten([
            for item in local.mod79.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod79.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 81: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod81 = {
        fields = flatten([
            for item in local.mod80.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod80.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 82: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod82 = {
        fields = flatten([
            for item in local.mod81.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod81.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 83: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod83 = {
        fields = flatten([
            for item in local.mod82.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod82.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 84: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod84 = {
        fields = flatten([
            for item in local.mod83.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod83.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 85: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod85 = {
        fields = flatten([
            for item in local.mod84.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod84.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 86: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod86 = {
        fields = flatten([
            for item in local.mod85.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod85.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 87: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod87 = {
        fields = flatten([
            for item in local.mod86.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod86.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 88: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod88 = {
        fields = flatten([
            for item in local.mod87.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod87.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 89: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod89 = {
        fields = flatten([
            for item in local.mod88.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod88.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 90: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod90 = {
        fields = flatten([
            for item in local.mod89.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod89.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 91: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod91 = {
        fields = flatten([
            for item in local.mod90.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod90.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 92: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod92 = {
        fields = flatten([
            for item in local.mod91.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod91.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 93: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod93 = {
        fields = flatten([
            for item in local.mod92.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod92.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 94: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod94 = {
        fields = flatten([
            for item in local.mod93.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod93.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 95: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod95 = {
        fields = flatten([
            for item in local.mod94.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod94.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 96: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod96 = {
        fields = flatten([
            for item in local.mod95.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod95.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 97: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod97 = {
        fields = flatten([
            for item in local.mod96.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod96.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 98: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod98 = {
        fields = flatten([
            for item in local.mod97.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod97.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 99: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod99 = {
        fields = flatten([
            for item in local.mod98.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod98.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }
    // Stage 100: one flat list of fields across all inputs. Items stay in input order, so later inputs follow earlier ones for every path.
    mod100 = {
        fields = flatten([
            for item in local.mod99.remaining:
            [
                for key in keys(item["value"]):
                {
                    key = jsonencode(concat(item["path"], [key])),
                    path = concat(item["path"], [key]),
                    value = item["value"][key],
                    is_final = item["value"][key] == null || !can(keys(item["value"][key]))
                }
            ]
        ])
        remaining = flatten([
            for item in local.mod99.remaining:
            [
                for key in keys(item["value"]):
                {
                    path = concat(item["path"], [key]),
                    value = item["value"][key]
                }
                if item["value"][key] != null && can(keys(item["value"][key]))
            ]
        ])
    }

    // Every flattened field from every stage, in stage order.
    all_fields = concat(
        local.mod0.fields,
        local.mod1.fields,
        local.mod2.fields,
        local.mod3.fields,
        local.mod4.fields,
        local.mod5.fields,
        local.mod6.fields,
        local.mod7.fields,
        local.mod8.fields,
        local.mod9.fields,
        local.mod10.fields,
        local.mod11.fields,
        local.mod12.fields,
        local.mod13.fields,
        local.mod14.fields,
        local.mod15.fields,
        local.mod16.fields,
        local.mod17.fields,
        local.mod18.fields,
        local.mod19.fields,
        local.mod20.fields,
        local.mod21.fields,
        local.mod22.fields,
        local.mod23.fields,
        local.mod24.fields,
        local.mod25.fields,
        local.mod26.fields,
        local.mod27.fields,
        local.mod28.fields,
        local.mod29.fields,
        local.mod30.fields,
        local.mod31.fields,
        local.mod32.fields,
        local.mod33.fields,
        local.mod34.fields,
        local.mod35.fields,
        local.mod36.fields,
        local.mod37.fields,
        local.mod38.fields,
        local.mod39.fields,
        local.mod40.fields,
        local.mod41.fields,
        local.mod42.fields,
        local.mod43.fields,
        local.mod44.fields,
        local.mod45.fields,
        local.mod46.fields,
        local.mod47.fields,
        local.mod48.fields,
        local.mod49.fields,
        local.mod50.fields,
        local.mod51.fields,
        local.mod52.fields,
        local.mod53.fields,
        local.mod54.fields,
        local.mod55.fields,
        local.mod56.fields,
        local.mod57.fields,
        local.mod58.fields,
        local.mod59.fields,
        local.mod60.fields,
        local.mod61.fields,
        local.mod62.fields,
        local.mod63.fields,
        local.mod64.fields,
        local.mod65.fields,
        local.mod66.fields,
        local.mod67.fields,
        local.mod68.fields,
        local.mod69.fields,
        local.mod70.fields,
        local.mod71.fields,
        local.mod72.fields,
        local.mod73.fields,
        local.mod74.fields,
        local.mod75.fields,
        local.mod76.fields,
        local.mod77.fields,
        local.mod78.fields,
        local.mod79.fields,
        local.mod80.fields,
        local.mod81.fields,
        local.mod82.fields,
        local.mod83.fields,
        local.mod84.fields,
        local.mod85.fields,
        local.mod86.fields,
        local.mod87.fields,
        local.mod88.fields,
        local.mod89.fields,
        local.mod90.fields,
        local.mod91.fields,
        local.mod92.fields,
        local.mod93.fields,
        local.mod94.fields,
        local.mod95.fields,
        local.mod96.fields,
        local.mod97.fields,
        local.mod98.fields,
        local.mod99.fields,
        local.mod100.fields,
    )

    // Maps left at the final stage are deeper than the supported limit.
    unprocessed_maps = local.mod100.remaining

    m101 = {}
    // Layers use try() with direct indexing instead of lookup(): lookup() unifies every attribute type of these
    // heterogeneous objects with its default, which costs seconds per layer on large inputs.
    // Rebuild every map at path depth 100 from its children using the parent index.
    m100 = {
        for field in try(local.merged_fields_by_depth["99"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m101[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 99 from its children using the parent index.
    m99 = {
        for field in try(local.merged_fields_by_depth["98"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m100[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 98 from its children using the parent index.
    m98 = {
        for field in try(local.merged_fields_by_depth["97"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m99[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 97 from its children using the parent index.
    m97 = {
        for field in try(local.merged_fields_by_depth["96"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m98[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 96 from its children using the parent index.
    m96 = {
        for field in try(local.merged_fields_by_depth["95"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m97[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 95 from its children using the parent index.
    m95 = {
        for field in try(local.merged_fields_by_depth["94"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m96[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 94 from its children using the parent index.
    m94 = {
        for field in try(local.merged_fields_by_depth["93"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m95[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 93 from its children using the parent index.
    m93 = {
        for field in try(local.merged_fields_by_depth["92"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m94[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 92 from its children using the parent index.
    m92 = {
        for field in try(local.merged_fields_by_depth["91"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m93[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 91 from its children using the parent index.
    m91 = {
        for field in try(local.merged_fields_by_depth["90"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m92[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 90 from its children using the parent index.
    m90 = {
        for field in try(local.merged_fields_by_depth["89"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m91[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 89 from its children using the parent index.
    m89 = {
        for field in try(local.merged_fields_by_depth["88"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m90[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 88 from its children using the parent index.
    m88 = {
        for field in try(local.merged_fields_by_depth["87"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m89[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 87 from its children using the parent index.
    m87 = {
        for field in try(local.merged_fields_by_depth["86"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m88[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 86 from its children using the parent index.
    m86 = {
        for field in try(local.merged_fields_by_depth["85"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m87[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 85 from its children using the parent index.
    m85 = {
        for field in try(local.merged_fields_by_depth["84"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m86[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 84 from its children using the parent index.
    m84 = {
        for field in try(local.merged_fields_by_depth["83"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m85[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 83 from its children using the parent index.
    m83 = {
        for field in try(local.merged_fields_by_depth["82"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m84[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 82 from its children using the parent index.
    m82 = {
        for field in try(local.merged_fields_by_depth["81"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m83[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 81 from its children using the parent index.
    m81 = {
        for field in try(local.merged_fields_by_depth["80"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m82[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 80 from its children using the parent index.
    m80 = {
        for field in try(local.merged_fields_by_depth["79"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m81[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 79 from its children using the parent index.
    m79 = {
        for field in try(local.merged_fields_by_depth["78"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m80[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 78 from its children using the parent index.
    m78 = {
        for field in try(local.merged_fields_by_depth["77"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m79[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 77 from its children using the parent index.
    m77 = {
        for field in try(local.merged_fields_by_depth["76"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m78[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 76 from its children using the parent index.
    m76 = {
        for field in try(local.merged_fields_by_depth["75"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m77[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 75 from its children using the parent index.
    m75 = {
        for field in try(local.merged_fields_by_depth["74"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m76[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 74 from its children using the parent index.
    m74 = {
        for field in try(local.merged_fields_by_depth["73"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m75[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 73 from its children using the parent index.
    m73 = {
        for field in try(local.merged_fields_by_depth["72"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m74[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 72 from its children using the parent index.
    m72 = {
        for field in try(local.merged_fields_by_depth["71"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m73[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 71 from its children using the parent index.
    m71 = {
        for field in try(local.merged_fields_by_depth["70"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m72[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 70 from its children using the parent index.
    m70 = {
        for field in try(local.merged_fields_by_depth["69"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m71[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 69 from its children using the parent index.
    m69 = {
        for field in try(local.merged_fields_by_depth["68"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m70[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 68 from its children using the parent index.
    m68 = {
        for field in try(local.merged_fields_by_depth["67"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m69[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 67 from its children using the parent index.
    m67 = {
        for field in try(local.merged_fields_by_depth["66"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m68[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 66 from its children using the parent index.
    m66 = {
        for field in try(local.merged_fields_by_depth["65"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m67[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 65 from its children using the parent index.
    m65 = {
        for field in try(local.merged_fields_by_depth["64"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m66[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 64 from its children using the parent index.
    m64 = {
        for field in try(local.merged_fields_by_depth["63"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m65[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 63 from its children using the parent index.
    m63 = {
        for field in try(local.merged_fields_by_depth["62"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m64[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 62 from its children using the parent index.
    m62 = {
        for field in try(local.merged_fields_by_depth["61"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m63[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 61 from its children using the parent index.
    m61 = {
        for field in try(local.merged_fields_by_depth["60"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m62[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 60 from its children using the parent index.
    m60 = {
        for field in try(local.merged_fields_by_depth["59"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m61[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 59 from its children using the parent index.
    m59 = {
        for field in try(local.merged_fields_by_depth["58"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m60[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 58 from its children using the parent index.
    m58 = {
        for field in try(local.merged_fields_by_depth["57"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m59[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 57 from its children using the parent index.
    m57 = {
        for field in try(local.merged_fields_by_depth["56"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m58[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 56 from its children using the parent index.
    m56 = {
        for field in try(local.merged_fields_by_depth["55"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m57[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 55 from its children using the parent index.
    m55 = {
        for field in try(local.merged_fields_by_depth["54"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m56[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 54 from its children using the parent index.
    m54 = {
        for field in try(local.merged_fields_by_depth["53"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m55[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 53 from its children using the parent index.
    m53 = {
        for field in try(local.merged_fields_by_depth["52"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m54[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 52 from its children using the parent index.
    m52 = {
        for field in try(local.merged_fields_by_depth["51"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m53[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 51 from its children using the parent index.
    m51 = {
        for field in try(local.merged_fields_by_depth["50"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m52[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 50 from its children using the parent index.
    m50 = {
        for field in try(local.merged_fields_by_depth["49"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m51[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 49 from its children using the parent index.
    m49 = {
        for field in try(local.merged_fields_by_depth["48"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m50[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 48 from its children using the parent index.
    m48 = {
        for field in try(local.merged_fields_by_depth["47"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m49[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 47 from its children using the parent index.
    m47 = {
        for field in try(local.merged_fields_by_depth["46"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m48[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 46 from its children using the parent index.
    m46 = {
        for field in try(local.merged_fields_by_depth["45"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m47[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 45 from its children using the parent index.
    m45 = {
        for field in try(local.merged_fields_by_depth["44"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m46[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 44 from its children using the parent index.
    m44 = {
        for field in try(local.merged_fields_by_depth["43"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m45[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 43 from its children using the parent index.
    m43 = {
        for field in try(local.merged_fields_by_depth["42"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m44[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 42 from its children using the parent index.
    m42 = {
        for field in try(local.merged_fields_by_depth["41"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m43[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 41 from its children using the parent index.
    m41 = {
        for field in try(local.merged_fields_by_depth["40"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m42[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 40 from its children using the parent index.
    m40 = {
        for field in try(local.merged_fields_by_depth["39"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m41[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 39 from its children using the parent index.
    m39 = {
        for field in try(local.merged_fields_by_depth["38"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m40[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 38 from its children using the parent index.
    m38 = {
        for field in try(local.merged_fields_by_depth["37"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m39[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 37 from its children using the parent index.
    m37 = {
        for field in try(local.merged_fields_by_depth["36"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m38[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 36 from its children using the parent index.
    m36 = {
        for field in try(local.merged_fields_by_depth["35"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m37[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 35 from its children using the parent index.
    m35 = {
        for field in try(local.merged_fields_by_depth["34"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m36[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 34 from its children using the parent index.
    m34 = {
        for field in try(local.merged_fields_by_depth["33"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m35[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 33 from its children using the parent index.
    m33 = {
        for field in try(local.merged_fields_by_depth["32"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m34[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 32 from its children using the parent index.
    m32 = {
        for field in try(local.merged_fields_by_depth["31"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m33[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 31 from its children using the parent index.
    m31 = {
        for field in try(local.merged_fields_by_depth["30"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m32[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 30 from its children using the parent index.
    m30 = {
        for field in try(local.merged_fields_by_depth["29"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m31[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 29 from its children using the parent index.
    m29 = {
        for field in try(local.merged_fields_by_depth["28"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m30[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 28 from its children using the parent index.
    m28 = {
        for field in try(local.merged_fields_by_depth["27"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m29[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 27 from its children using the parent index.
    m27 = {
        for field in try(local.merged_fields_by_depth["26"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m28[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 26 from its children using the parent index.
    m26 = {
        for field in try(local.merged_fields_by_depth["25"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m27[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 25 from its children using the parent index.
    m25 = {
        for field in try(local.merged_fields_by_depth["24"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m26[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 24 from its children using the parent index.
    m24 = {
        for field in try(local.merged_fields_by_depth["23"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m25[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 23 from its children using the parent index.
    m23 = {
        for field in try(local.merged_fields_by_depth["22"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m24[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 22 from its children using the parent index.
    m22 = {
        for field in try(local.merged_fields_by_depth["21"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m23[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 21 from its children using the parent index.
    m21 = {
        for field in try(local.merged_fields_by_depth["20"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m22[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 20 from its children using the parent index.
    m20 = {
        for field in try(local.merged_fields_by_depth["19"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m21[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 19 from its children using the parent index.
    m19 = {
        for field in try(local.merged_fields_by_depth["18"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m20[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 18 from its children using the parent index.
    m18 = {
        for field in try(local.merged_fields_by_depth["17"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m19[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 17 from its children using the parent index.
    m17 = {
        for field in try(local.merged_fields_by_depth["16"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m18[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 16 from its children using the parent index.
    m16 = {
        for field in try(local.merged_fields_by_depth["15"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m17[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 15 from its children using the parent index.
    m15 = {
        for field in try(local.merged_fields_by_depth["14"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m16[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 14 from its children using the parent index.
    m14 = {
        for field in try(local.merged_fields_by_depth["13"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m15[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 13 from its children using the parent index.
    m13 = {
        for field in try(local.merged_fields_by_depth["12"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m14[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 12 from its children using the parent index.
    m12 = {
        for field in try(local.merged_fields_by_depth["11"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m13[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 11 from its children using the parent index.
    m11 = {
        for field in try(local.merged_fields_by_depth["10"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m12[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 10 from its children using the parent index.
    m10 = {
        for field in try(local.merged_fields_by_depth["9"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m11[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 9 from its children using the parent index.
    m9 = {
        for field in try(local.merged_fields_by_depth["8"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m10[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 8 from its children using the parent index.
    m8 = {
        for field in try(local.merged_fields_by_depth["7"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m9[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 7 from its children using the parent index.
    m7 = {
        for field in try(local.merged_fields_by_depth["6"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m8[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 6 from its children using the parent index.
    m6 = {
        for field in try(local.merged_fields_by_depth["5"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m7[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 5 from its children using the parent index.
    m5 = {
        for field in try(local.merged_fields_by_depth["4"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m6[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 4 from its children using the parent index.
    m4 = {
        for field in try(local.merged_fields_by_depth["3"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m5[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 3 from its children using the parent index.
    m3 = {
        for field in try(local.merged_fields_by_depth["2"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m4[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 2 from its children using the parent index.
    m2 = {
        for field in try(local.merged_fields_by_depth["1"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m3[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
    // Rebuild every map at path depth 1 from its children using the parent index.
    m1 = {
        for field in try(local.merged_fields_by_depth["0"], []):
        field.key => {final_val = field.value, sub_val = {
            for child in try(local.children_by_parent[field.key], []):
            child.path[length(child.path) - 1] => try(local.m2[child.key], child.value)
        }}[field.is_final ? "final_val" : "sub_val"]
    }
}