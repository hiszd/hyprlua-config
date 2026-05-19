-- Save this as ~/.config/hypr/inspect.lua
local inspect = {
  _VERSION = 'inspect.lua 3.1.3-vanilla',
  _URL = 'https://github.com/kikito/inspect.lua',
  _DESCRIPTION = 'Human-readable representations of Lua tables',
}

-- Unique symbols for path filtering matching official spec
inspect.KEY = setmetatable({}, { __tostring = function() return 'inspect.KEY' end })
inspect.METATABLE = setmetatable({}, { __tostring = function() return 'inspect.METATABLE' end })

-- Helper to safely copy and grow path structures for options.process
local function makePath(path, ...)
  local keys = { ... }
  local newPath = {}
  for i = 1, #path do newPath[i] = path[i] end
  for i = 1, #keys do table.insert(newPath, keys[i]) end
  return newPath
end

-- Phase 1: Recursive Pre-Processing (Handles options.process hooks)
local function processRecursive(process, item, path, visited)
  if item == nil then return nil end
  if visited[item] then return visited[item] end

  local processed = process(item, path)
  if type(processed) ~= 'table' then
    return processed
  end

  local processedCopy = {}
  visited[item] = processedCopy

  -- Track fields and keys
  for k, v in pairs(processed) do
    local kPath = makePath(path, k, inspect.KEY)
    local processedKey = processRecursive(process, k, kPath, visited)
    if processedKey ~= nil then
      local vPath = makePath(path, processedKey)
      local processedValue = processRecursive(process, v, vPath, visited)
      processedCopy[processedKey] = processedValue
    end
  end

  -- Track Metatables
  local mt = getmetatable(processed)
  if mt then
    local mtPath = makePath(path, processedCopy, inspect.METATABLE)
    local processedMt = processRecursive(process, mt, mtPath, visited)
    if type(processedMt) == 'table' then
      setmetatable(processedCopy, processedMt)
    end
  end

  return processedCopy
end

-- Phase 2: Structural Inspector Object
local Inspector = {}
Inspector.__index = Inspector

function Inspector:register(item)
  local t = type(item)
  if t == 'table' or t == 'function' or t == 'userdata' or t == 'thread' then
    if not self.ids[item] then
      self.ids[item] = self.nextId
      self.nextId = self.nextId + 1
    else
      self.repeated[item] = true
    end
  end
end

function Inspector:preScan(item, currentDepth)
  if currentDepth > self.depth then return end
  if type(item) ~= 'table' then
    self:register(item)
    return
  end

  if self.ids[item] then
    self.repeated[item] = true
    return
  end

  self:register(item)

  for k, v in pairs(item) do
    self:preScan(k, currentDepth + 1)
    self:preScan(v, currentDepth + 1)
  end

  local mt = getmetatable(item)
  if mt then
    self:preScan(mt, currentDepth + 1)
  end
end

function Inspector:puts(...)
  local args = { ... }
  for i = 1, #args do
    table.insert(self.buffer, tostring(args[i]))
  end
end

function Inspector:tabify(currentDepth)
  self:puts(self.newline, string.rep(self.indent, currentDepth))
end

local function escape(str)
  return string.format("%q", str):gsub("\\\n", "\\n")
end

-- Custom Sort logic matching official alphanumeric priorities
local defaultTypeOrders = {
  ['number'] = 1,
  ['boolean'] = 2,
  ['string'] = 3,
  ['table'] = 4,
  ['function'] = 5,
  ['userdata'] = 6,
  ['thread'] = 7
}

local function sortKeys(a, b)
  local ta, tb = type(a), type(b)
  if ta ~= tb then
    return (defaultTypeOrders[ta] or 100) < (defaultTypeOrders[tb] or 100)
  end
  if ta == 'string' or ta == 'number' then
    return a < b
  elseif ta == 'boolean' then
    return not a and b
  else
    return tostring(a) < tostring(b)
  end
end

local function getSequenceLength(t)
  local i = 1
  while rawget(t, i) ~= nil do i = i + 1 end
  return i - 1
end

function Inspector:putValue(v, currentDepth)
  local t = type(v)
  if t == 'string' then
    self:puts(escape(v))
  elseif t == 'number' or t == 'boolean' or t == 'nil' then
    self:puts(tostring(v))
  elseif t == 'table' then
    self:putTable(v, currentDepth)
  else
    self:puts("<" .. t .. " " .. self.ids[v] .. ">")
  end
end

function Inspector:putTable(t, currentDepth)
  if t == inspect.KEY or t == inspect.METATABLE then
    self:puts(tostring(t))
    return
  end

  if self.level >= self.depth then
    self:puts("{...}")
    return
  end

  if self.visited[t] then
    self:puts("<table " .. self.ids[t] .. ">")
    return
  end

  if self.repeated[t] then
    self:puts("<" .. self.ids[t] .. ">")
  end

  self.visited[t] = true
  self.level = self.level + 1

  local seqLen = getSequenceLength(t)
  local nonSeqKeys = {}
  for k, _ in pairs(t) do
    local isSeq = type(k) == 'number' and k >= 1 and k <= seqLen and math.floor(k) == k
    if not isSeq then table.insert(nonSeqKeys, k) end
  end
  table.sort(nonSeqKeys, sortKeys)

  local mt = getmetatable(t)
  local hasNonSeq = #nonSeqKeys > 0 or mt ~= nil
  local hasSeq = seqLen > 0

  self:puts("{")

  if not hasSeq and not hasNonSeq then
    self:puts("}")
  else
    local multiLine = hasNonSeq
    if hasSeq and not multiLine then
      if seqLen > 5 then
        multiLine = true
      else
        for i = 1, seqLen do
          if type(t[i]) == 'table' then
            multiLine = true
            break
          end
        end
      end
    end

    if multiLine then
      if hasSeq then
        for i = 1, seqLen do
          self:tabify(currentDepth + 1)
          self:putValue(t[i], currentDepth + 1)
          if i < seqLen or hasNonSeq then self:puts(",") end
        end
      end

      if #nonSeqKeys > 0 then
        for i, k in ipairs(nonSeqKeys) do
          self:tabify(currentDepth + 1)
          if type(k) == 'string' and k:match("^[%a_][%w_]*$") then
            self:puts(k .. " = ")
          else
            self:puts("[")
            self:putValue(k, currentDepth + 1)
            self:puts("] = ")
          end
          self:putValue(t[k], currentDepth + 1)
          if i < #nonSeqKeys or mt ~= nil then self:puts(",") end
        end
      end

      if mt then
        self:tabify(currentDepth + 1)
        self:puts("<metatable> = ")
        self:putValue(mt, currentDepth + 1)
      end

      self:tabify(currentDepth)
      self:puts("}")
    else
      self:puts(" ")
      for i = 1, seqLen do
        self:putValue(t[i], currentDepth)
        if i < seqLen then self:puts(", ") end
      end
      self:puts(" }")
    end
  end

  self.level = self.level - 1
  self.visited[t] = nil
end

-- Core Function API
function inspect.inspect(root, options)
  options = options or {}
  local depth = options.depth or math.huge
  local process = options.process
  local indent = options.indent or "  "
  local newline = options.newline or "\n"

  if process then
    root = processRecursive(process, root, {}, {})
  end

  local inspector = setmetatable({
    buffer = {},
    ids = {},
    repeated = {},
    visited = {},
    nextId = 1,
    depth = depth,
    level = 0,
    indent = indent,
    newline = newline
  }, Inspector)

  inspector:preScan(root, 0)
  inspector:putValue(root, 0)

  return table.concat(inspector.buffer)
end

setmetatable(inspect, {
  __call = function(_, root, options)
    return inspect.inspect(root, options)
  end
})

return inspect
