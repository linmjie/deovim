local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
    s('lferr', t{
        'if err != nil {',
        '    log.Fatal(err)',
        '}'
    }),

    s('perr', t{
        'if err != nil {',
        '    panic(err)',
        '}'
    }),
}
