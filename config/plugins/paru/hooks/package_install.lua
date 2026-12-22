function PLUGIN:PackageInstall(ctx)
  local pkgs = {}
  for _, pkg in ipairs(ctx.packages) do
    table.insert(pkgs, pkg.name)
  end
  if #pkgs > 0 then
    os.execute("paru -S --needed --noconfirm " .. table.concat(pkgs, " "))
  end
end
