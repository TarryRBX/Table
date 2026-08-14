# Table

A minimal set of functional utilities for working with Luau tables. Works on
array and dictionary tables alike.

## Installation

Add Table as a Git submodule in your project's `lib` directory:

```bash
git submodule add https://github.com/TarryRBX/Table lib/Table
```

When cloning a project that already includes Table, fetch the submodule with:

```bash
git clone --recurse-submodules <project-url>
# or, for an existing clone:
git submodule update --init
```

### Wiring into `default.project.json`

Rojo maps folders in `lib` to instances in the data model. Add Table under
`ReplicatedStorage`:

```json
{
  "name": ...,
  "tree": {
    "ReplicatedStorage": {
      "Table": { "$path": "lib/Table" },
      ...
    },
    ...
  }
}
```

Table is then requireable as `ReplicatedStorage.Table`.

## Usage

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Table = require(ReplicatedStorage.Table)
```

Every function takes the table as its first argument and leaves the original
untouched — callbacks receive `(item, index, tbl)`:

```lua
local Players = game:GetService("Players")
local names = Table.map(Players:GetPlayers(), function(player)
  return player.Name
end)
```

## API

### `Table.all(tbl, fn)`

Returns `true` if `fn` returns `true` for every item.

```lua
local items = { "apple", "banana", "cherry" }
Table.all(items, function(item) return #item > 3 end) -- true
```

### `Table.some(tbl, fn)`

Returns `true` if `fn` returns `true` for any item.

```lua
local items = { 1, 2, 3, 4 }
Table.some(items, function(item) return item > 3 end) -- true
```

### `Table.map(tbl, fn)`

Builds a new table from each `(item, index)` pair; returning a second value
overrides the key.

```lua
local names = Table.map({ "a", "b" }, function(item)
  return item:upper()
end) -- { "A", "B" }

local indexed = Table.map({ "a", "b" }, function(item, index)
  return item, ("k%d"):format(index)
end) -- { k1 = "a", k2 = "b" }
```

### `Table.filter(tbl, fn)`

Returns a new table with only items for which `fn` returns `true`; numeric
keys are re-indexed consecutively.

```lua
local odds = Table.filter({ 1, 2, 3, 4 }, function(item)
  return item % 2 == 1
end) -- { 1, 3 }

local tags = Table.filter({ red = true, blue = false }, function(item)
  return item
end) -- { red = true }
```

### `Table.merge(...)`

Merges multiple tables into one; numeric entries are appended, string keys
overwrite.

```lua
Table.merge({ 1, 2 }, { 3 }, { x = "a" }) -- { 1, 2, 3, x = "a" }
```

### `Table.keys(tbl)`

Returns the table's keys as a list.

```lua
Table.keys({ red = true, blue = false }) -- { "red", "blue" }
```

### `Table.values(tbl)`

Returns the table's values as a list.

```lua
Table.values({ red = true, blue = false }) -- { true, false }
```

### `Table.flat(list)`

Flattens a list of lists into one list.

```lua
Table.flat({ { 1, 2 }, { 3 } }) -- { 1, 2, 3 }
```

### `Table.join(...)`

Joins multiple lists into one list.

```lua
Table.join({ 1, 2 }, { 3, 4 }) -- { 1, 2, 3, 4 }
```

### `Table.count(tbl)`

Returns the number of entries in the table.

```lua
Table.count({ a = 1, b = 2 }) -- 2
```
