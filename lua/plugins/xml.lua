local root = vim.fn.stdpath("config") .. "/prettier-xml"
local prettier_bin = root .. "/node_modules/.bin/prettier"
local xml_plugin = root .. "/node_modules/@prettier/plugin-xml/src/plugin.js"

return {
  {
    "stevearc/conform.nvim",
    optional = true,
    ---@param opts ConformOpts
    opts = function(_, opts)
      opts.formatters = opts.formatters or {}
      opts.formatters.prettier_xml = {
        command = prettier_bin,
        args = {
          "--plugin",
          xml_plugin,
          "--parser",
          "xml",
          "--xml-whitespace-sensitivity",
          "ignore",
          "--stdin-filepath",
          "$FILENAME",
        },
        -- fail quietly (rather than erroring on every save) if the install is missing
        condition = function()
          return vim.fn.executable(prettier_bin) == 1
        end,
      }

      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.xml = { "prettier_xml" }
    end,
  },
}
