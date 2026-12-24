if vim.o.exrc then
	vim.api.nvim_create_autocmd("User", {
		pattern = "PersistenceLoadPre",
		callback = function(args)
			if vim.fn.filereadable(".nvim.lua") == 1 then
				local exrc = vim.secure.read(".nvim.lua")
				if type(exrc) == "string" then
					local source, err = loadstring(exrc, "@.nvim.lua")
					if err then
						vim.notify("Error loading .nvim.lua: " .. err, vim.log.levels.ERROR)
						return
					end
					if source then
						local ok, err = pcall(source)
						if not ok then
							vim.notify("Error executing .nvim.lua: " .. err, vim.log.levels.ERROR)
						end
					end
				end
			end
		end,
	})
end
