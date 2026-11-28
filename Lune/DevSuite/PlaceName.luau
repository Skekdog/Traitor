local config = require("./Config")

return config.ReadString(config.Root, "file_name") or "game.rbxl"