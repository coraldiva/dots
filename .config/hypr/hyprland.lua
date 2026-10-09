local confDir = os.getenv("HOME") .. "/.config/hypr/conf/"

local files = {
  "00-base",
  "01-blur",
  "02-binds-apps",
  "03-binds-windows",
  "04-binds-layouts",
  "05-binds-system",
  "06-binds-media",
  "07-binds-submaps",
  "08-window-rules",
}

for _, name in ipairs(files) do
  local path = confDir .. name .. ".lua"
  local chunk = loadfile(path)
  if chunk then chunk() else print("[hypr] missing " .. path) end
end
