function PLUGIN:PackageInstalled(ctx)
  local cmd = require("cmd")
  local results = {}
  for _, pkg in ipairs(ctx.packages) do
    local ok, out = pcall(cmd.exec, "pacman -Q " .. pkg.name)
    if ok and out then
      local ver = out:match("^%S+%s+(%S+)")
      table.insert(results, { name = pkg.name, version = ver, installed = true })
    else
      table.insert(results, { name = pkg.name, installed = false })
    end
  end
  return results
end
