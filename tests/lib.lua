-- Shared test harness for Mesen2 headless test runner
local T = {}
local ROOT = os.getenv("ROOT") or "."
T.ROOT = ROOT
local HEX = 16
local EXIT_OK, EXIT_FAILED, EXIT_ERROR = 0, 1, 2

T.RAM = emu.memType.nesInternalRam
T.PPU = emu.memType.nesPpuMemory
T.OAM = emu.memType.nesSpriteRam

T.sym = {}
local mlb = io.open(ROOT .. "/nes-tdd-demo.mlb")
if mlb then
  for line in mlb:lines() do
    local lo, name = line:match("^[RG]:(%x+)[-%x]*:(%S+)$")
    if lo then T.sym[name] = tonumber(lo, HEX) end
  end
  mlb:close()
end
local sym, RAM = T.sym, T.RAM

local function addr(name)
  if type(name) == "number" then return name end
  return assert(sym[name] or sym[name .. ".0"], "no symbol " .. tostring(name))
end
function T.u8(name) return emu.read(addr(name), RAM) end

T.checks, T.failures = 0, 0
local section_name, failed_sections = nil, {}
function T.section(name) section_name = name; print("-- " .. name) end

function T.check(cond, msg)
  T.checks = T.checks + 1
  if cond then
    local pass_msg = msg:gsub("^FAIL:%s*", "")
    print((pass_msg:match("^PASS") and "" or "PASS: ") .. pass_msg)
  else
    T.failures = T.failures + 1
    local out = msg:match("^FAIL") and msg or ("FAIL: " .. msg)
    print(out)
    local last = failed_sections[#failed_sections]
    if section_name and last ~= section_name then failed_sections[#failed_sections + 1] = section_name end
  end
end

local held = {}
function T.hold(buttons) held = buttons end
function T.wait(n) for _ = 1, (n or 1) do coroutine.yield() end end
function T.press(buttons, n) held = buttons; T.wait(n or 1); held = {} end
function T.wait_until(fn, max)
  for _ = 1, max do
    if fn() then return true end
    coroutine.yield()
  end
  return fn()
end

local NT_BASE, NT_COLS = 0x2000, 32
function T.nt_text(col, row, len)
  local c = {}
  for i = 0, len - 1 do
    c[#c + 1] = string.char(emu.read(NT_BASE + row * NT_COLS + col + i, T.PPU))
  end
  return table.concat(c)
end

local function printable(s)
  return (s:gsub("[^ -~]", function(c)
    return string.format("\\x%02x", c:byte())
  end))
end

function T.oam(i)
  local base = (i or 0) * 4
  return {
    y = emu.read(base, T.OAM),
    tile = emu.read(base + 1, T.OAM),
    attr = emu.read(base + 2, T.OAM),
    x = emu.read(base + 3, T.OAM),
  }
end

function T.oam(i)
  local base = (i or 0) * 4
  return {
    y = emu.read(base, T.OAM),
    tile = emu.read(base + 1, T.OAM),
    attr = emu.read(base + 2, T.OAM),
    x = emu.read(base + 3, T.OAM),
  }
end

function T.check_text(col, row, expected)
  local got = T.nt_text(col, row, #expected)
  T.check(got == expected, string.format('FAIL: nametable row %d col %d expected "%s" got "%s"', row, col, expected, printable(got)))
end

function T.shot(name)
  local f = io.open(ROOT .. "/tests/out/" .. name .. ".png", "wb")
  if f then f:write(emu.takeScreenshot()); f:close() end
end

function T.run(body, max_frames)
  local co = coroutine.create(body)
  local done, frame = false, 0
  local function finish()
    done = true
    if T.checks == 0 then T.check(false, "no check ran") end
    print(string.format("%d checks, %d failed", T.checks, T.failures))
    if #failed_sections > 0 then print("failed in: " .. table.concat(failed_sections, "; ")) end
    print(T.failures == 0 and "ALL PASSED" or (T.failures .. " FAILED"))
    emu.stop(T.failures == 0 and EXIT_OK or EXIT_FAILED)
  end
  emu.addEventCallback(function()
    local ok, err = pcall(function() emu.setInput(held, 0) end)
    if not ok then print("ERROR " .. tostring(err)); emu.stop(EXIT_ERROR) end
  end, emu.eventType.inputPolled)
  emu.addEventCallback(function()
    local ok, err = pcall(function()
      if done then return end
      frame = frame + 1
      if max_frames and frame > max_frames then
        T.check(false, "watchdog: test did not finish in " .. max_frames .. " frames")
        return finish()
      end
      local resume_ok, resume_err = coroutine.resume(co)
      if not resume_ok then
        print("ERROR " .. tostring(resume_err))
        done = true
        return emu.stop(EXIT_ERROR)
      end
      if coroutine.status(co) == "dead" then finish() end
    end)
    if not ok then
      print("ERROR " .. tostring(err))
      done = true
      emu.stop(EXIT_ERROR)
    end
  end, emu.eventType.endFrame)
end

return T
