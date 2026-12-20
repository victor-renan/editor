return {
  "nvim-neotest/neotest",
  optional = true,
  dependencies = {
    "nvim-neotest/nvim-nio",
    "antoinemadec/FixCursorHold.nvim",
    "V13Axel/neotest-pest",
    "olimorris/neotest-phpunit",
  },
  opts = {
    adapters = {
      "neotest-pest",
      ["neotest-phpunit"] = {
        root_ignore_files = { "tests/Pest.php" },
      },
    },
  },
}
