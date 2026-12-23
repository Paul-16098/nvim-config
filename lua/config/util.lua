---@type table
local M = {}

M.str = {}

---@param src string
---@param pattern string | table
---@param plain boolean?
---@return boolean
M.str.contains = function(src, pattern, plain)
	local plain = (plain ~= nil) and plain or true
	if type(pattern) == "string" then
		return src:find(pattern, 1, plain) ~= nil
	elseif type(pattern) == "table" then
		for _, p in ipairs(pattern) do
			if src:find(p, 1, plain) ~= nil then
				return true
			end
		end
	end
	error("pattern must be string or table")
end
---@param src string
---@param sep string?
---@return string[]
M.str.split = function(src, sep)
	local sep = sep or "%s+"
	local result = {}
	for part in string.gmatch(src, "([^" .. sep .. "]+)") do
		table.insert(result, part)
	end
	return result
end

M.ast = {}

--- 获取函数的源码文本（仅当函数来自真实文件时可靠）
--- @param func function
--- @return string|nil
M.ast.get_function_source = function(func)
	local info = debug.getinfo(func, "S")
	if not info or not info.source then
		return nil
	end
	-- 只有 '@path' 形式才对应真实文件
	if info.source:sub(1, 1) ~= "@" then
		return nil
	end
	local path = info.source:sub(2)
	local lines = vim.fn.readfile(path)
	if #lines == 0 then
		return nil
	end
	local start_line = math.max(info.linedefined or 1, 1)
	local end_line = math.min(info.lastlinedefined or #lines, #lines)
	if start_line > #lines then
		return nil
	end
	return table.concat(lines, "\n", start_line, end_line)
end

--- 递归判断节点的点分路径是否精确匹配
--- @param node TSNode
--- @param path string[] 例如 { 'vim', 'lsp', 'rpc', 'start' }
--- @param src string
--- @return boolean
M.ast.matches_dot_path = function(node, path, src)
	if #path == 0 then
		return false
	end
	local t = node:type()
	if t == "identifier" then
		return #path == 1 and vim.treesitter.get_node_text(node, src) == path[1]
	elseif t == "dot_index_expression" then
		local tbl = node:field("table")[1]
		local field = node:field("field")[1]
		if not tbl or not field then
			return false
		end
		if vim.treesitter.get_node_text(field, src) ~= path[#path] then
			return false
		end
		local sub = {}
		for i = 1, #path - 1 do
			sub[i] = path[i]
		end
		return M.ast.matches_dot_path(tbl, sub, src)
	end
	return false
end

M.table = {}
---@param tbl table
---@param value any
---@return boolean
M.table.contains = function(tbl, value)
	for _, v in pairs(tbl) do
		if v == value then
			return true
		end
	end
	return false
end

return M
