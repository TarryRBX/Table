local Table = {}

--- Return true if all items of table return true by fn.
function Table.all<K, V>(self: { [K]: V }, fn: (item: V, index: K, tbl: { [K]: V }) -> boolean)
  for index, item in pairs(self) do
    if not fn(item, index, self) then return false end
  end
  return true
end

--- Return true if some items of table return true by fn.
function Table.some<K, V>(self: { [K]: V }, fn: (item: V, index: K, tbl: { [K]: V }) -> boolean)
  for index, item in pairs(self) do
    if fn(item, index, self) then return true end
  end
  return false
end

--- Map over table of items.
function Table.map<K, V, UK, U>(
  self: { [K]: V },
  fn: (item: V, index: K, tbl: { [K]: V }) -> (U, UK?)
): { [UK]: U }
  local out: { [UK]: U } = {}
  for index, item in pairs(self) do
    local newItem, newIndex = fn(item, index, self)
    out[newIndex or index] = newItem
  end
  return out
end

--- Filter table.
function Table.filter<K, V>(
  self: { [K]: V },
  fn: (item: V, index: K, tbl: { [K]: V }) -> boolean
): { [K]: V }
  local out: { [K]: V } = {}
  for key, value in pairs(self) do
    if fn(value, key, self) then
      if type(key) == "number" then
        table.insert(out :: any, value)
      else
        out[key] = value
      end
    end
  end
  return out
end

--- Merge tables.
function Table.merge<K, V>(...: { [K]: V }): { [K]: V }
  local out: { [K]: V } = {}
  for _, tbl in ipairs({ ... }) do
    for key, value in pairs(tbl) do
      if type(key) == "number" then
        table.insert(out :: any, value)
      else
        out[key] = value
      end
    end
  end
  return out
end

--- Get table keys in a list.
function Table.keys<K>(self: { [K]: any }): { K }
  local keys: { K } = {}
  for key, _ in pairs(self) do
    table.insert(keys, key)
  end
  return keys
end

--- Get table values in a list.
function Table.values<V>(self: { [any]: V }): { V }
  local values: { V } = {}
  for _, value in pairs(self) do
    table.insert(values, value)
  end
  return values
end

--- Flatten list of lists.
function Table.flat<V>(self: { { V } }): { V }
  local out: { V } = {}
  for _, list in ipairs(self) do
    for _, item in ipairs(list) do
      table.insert(out, item)
    end
  end
  return out
end

--- Join lists into one list.
function Table.join<V>(...: { V }) return Table.flat({ ... }) end

--- Count items in table.
function Table.count(t: { [any]: any }): number
  local c = 0
  for _, _ in pairs(t) do
    c = c + 1
  end
  return c
end

return Table
