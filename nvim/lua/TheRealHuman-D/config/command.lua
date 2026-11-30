vim.api.nvim_create_user_command("MavenNew", function(opts)
	local parts = vim.split(opts.args, " ")
	local groupId = parts[1] or "com.thecontributor"
	local artifactId = parts[2] or "side-project"
	local cmd = string.format(
		"mvn archetype:generate -DgroupId=%s -DartifactId=%s "
			.. "-DarchetypeArtifactId=maven-archetype-quickstart "
			.. "-DarchetypeVersion=1.4 -DinteractiveMode=false",
		groupId,
		artifactId
	)
	vim.cmd("split | term " .. cmd)
end, { nargs = "*" })

vim.keymap.set("n", "<leader>mn", ":MavenNew", { desc = "New Maven Project" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "fxml", "xml" },
	callback = function()
		vim.keymap.set("n", "<leader>Sb", function()
			vim.fn.jobstart({ "SceneBuilder", vim.api.nvim_buf_get_name(0) })
		end, { desc = "Open in Scene Builder", buffer = true })
	end,
})
