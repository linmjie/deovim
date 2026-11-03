---@diagnostic disable: unused-local
local fstr = require("linmjie.fstr_converter")

local cout_format = function(builder, fmt)
    if string.match(fmt, "[<>]%d+") then
        local char = string.sub(fmt, 1, 1)
        if char == "<" then
            table.insert(builder, "std::left")
        else
            table.insert(builder, "std::right")
        end
            table.insert(builder, "std::setw(" .. string.sub(fmt, 2) .. ")")
    end
end

local options = {
	cout = function(str, opts)
		local format_table = fstr.fstr_to_concatenatable_strlist(str)
		local builder = { "std::cout" }
		for index, value in ipairs(format_table) do
            -- print("value: ", value)
			if type(value) == "string" then
				table.insert(builder, value)
			else
				-- currently only supports justify left and right
				local expr, fmt = value.expr, value.fmt
                if fmt ~= nil then
                    cout_format(builder, fmt)
                end
				assert(type(expr) == "string", "oopsies, improper type!")
				table.insert(builder, expr)
			end
		end
		table.insert(builder, "'\\n';")
		return table.concat(builder, " << ")
	end,
}

vim.api.nvim_create_user_command("Tester", function(opts)
	if opts == nil then
		print("Choose an output to convert to")
		return
	end
	print(opts.args)
end, {
	nargs = 1,
})

vim.api.nvim_create_user_command("FstrConvert", function(opts)
	if opts == nil then
		-- TODO: make error
		print("uhm this is bad")
		return
	end
	local get_converted_fstr = options[opts.args]
	if get_converted_fstr == nil or type(get_converted_fstr) ~= "function" then
		print("Please choose a valid option")
		return
	end
	local str = vim.api.nvim_get_current_line()
    local starting_whitespace = string.match(str, '^%s*')
	local str_portion = string.match(str, '".*"')
	local new_str = get_converted_fstr(str_portion, opts)

    local buf = vim.api.nvim_get_current_buf()
    -- only care for column number (which gets the entire row)
    local row = vim.api.nvim_win_get_cursor(0)[1]

    vim.api.nvim_buf_set_lines(buf, row, row, false, {starting_whitespace .. new_str})
end, {
	nargs = 1,
})
