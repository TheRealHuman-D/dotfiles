return {
	"L3MON4D3/LuaSnip",
	version = "v2.*",
	build = "make install_jsregexp",
	dependencies = {
		"rafamadriz/friendly-snippets",
	},
	config = function()
		require("luasnip.loaders.from_vscode").lazy_load()
		local ls = require("luasnip")
		ls.setup({
			enable_autosnippets = true,
		})
		local s = ls.snippet
		local t = ls.text_node
		local i = ls.insert_node
		ls.add_snippets("xml", {
			s({ trig = "fxml", snippetType = "autosnippet" }, {
				t({
					'<?xml version="1.0" encoding="UTF-8"?>',
					"",
					"<?import javafx.scene.layout.VBox?>",
					"<?import javafx.scene.control.*?>",
					"",
					'<VBox xmlns="http://javafx.com/javafx/21"',
					'      xmlns:fx="http://javafx.com/fxml/1"',
					'      fx:controller="',
				}),
				i(1, "com.example.Controller"),
				t({
					'">',
					"    ",
				}),
				i(0),
				t({
					"",
					"</VBox>",
				}),
			}),
		})
		ls.add_snippets("css", {
			s("/*", { t("/* "), i(1), t(" */") }),
		})
		ls.add_snippets("css", {
			s("cmt", {
				t({ "/************************* ", "         " }),
				i(1),
				t({ "", "*************************/" }),
				i(0),
			}),
		})
		ls.add_snippets("html", {
			s("cmt", {
				t({ "<!------------------------", "         " }),
				i(1),
				t({ "", "------------------------->" }),
				i(0),
			}),
			ls.add_snippets("gitignore", {
				s("template", {
					t(vim.split(
						[[
                target/
                !.mvn/wrapper/maven-wrapper.jar
                !**/src/main/**/target/
                !**/src/test/**/target/
                .kotlin

                ### IntelliJ IDEA ###
                .idea/modules.xml
                .idea/jarRepositories.xml
                .idea/compiler.xml
                .idea/libraries/
                *.iws
                *.iml
                *.ipr

                ### Eclipse ###
                .apt_generated
                .classpath
                .factorypath
                .project
                .settings
                .springBeans
                .sts4-cache

                ### NetBeans ###
                /nbproject/private/
                /nbbuild/
                /dist/
                /nbdist/
                /.nb-gradle/
                build/
                !**/src/main/**/build/
                !**/src/test/**/build/

                ### VS Code ###
                .vscode/

                ### Mac OS ###
                .DS_Store]],
						"\n",
						{ plain = true }
					)),
				}),
			}),
		})
		vim.keymap.set({ "i" }, "<M-K>", function()
			ls.expand()
		end, { silent = true })
		vim.keymap.set({ "i", "s" }, "<C-J>", function()
			ls.jump(1)
		end, { silent = true })
		vim.keymap.set({ "i", "s" }, "<C-L>", function()
			ls.jump(-1)
		end, { silent = true })
		vim.keymap.set({ "i", "s" }, "<M-0>", function()
			if ls.choice_active() then
				ls.change_choice(1)
			end
		end, { silent = true })
	end,
}
