-- space lord main --

local M = {}

function M.setup() 

	local plt_main = {
		-- BG
		bg				= "#1d1b1e",
		bglt			= "#38363a",
		bgdrk			= "#141318",

		-- TXT
		fg				= "#c9a8f0",
		fg1			= "#5fb772",
		cmt			= "#20a36e",	

		-- SYNTAX KWORDS
		label			= "#4045c4",
		kwd			= "#bc6ec5",
		oprt			= "#5720a3",
		statem		= "#b888e2",
		
		-- SYNTAX VALUES
		str			= "#46aa5b",
		fnc			= "#9c20a3",
		var			= "#ce61c1",
		nbr			= "#7cbc7a",
		types			= "#712aaa",
		const			= "#3d2aaa",
		todo			= "#c1a264",
		
		
		-- OTHER COLORS
		prpl			= "#7d00c1",
		drkprpl		= "#73347a",
		grey			= "#7f7f7f",
		red			= "#e8351e",
		yellow_lt	= "#f4ed5f",
		blue			= "#491ee8",

	}

	local colorize = {
		Normal		= { fg = plt_main.fg,	bg = plt_main.bg		},
		
		NormalFloat	= { fg = plt_main.fg1,	bg = plt_main.bgdrk	},
		FloatBorder	= { fg = plt_main.fg,	bg = plt_main.bgdrk	},
		StatusLine	= { fg = plt_main.fg1,	bg = plt_main.prpl	},
		
		String		= { fg = plt_main.str },
		Number		= { fg = plt_main.nbr },
		Function		= { fg = plt_main.fnc },
		Keyword		= { fg = plt_main.kwd },
		Comment		= { fg = plt_main.cmt },
		Boolean		= { fg = plt_main.nbr },
		Constant		= { fg = plt_main.const},
		Operator		= { fg = plt_main.oprt},
		Statement	= { fg = plt_main.statem},
		Type			= { fg = plt_main.types},
		Label			= { fg = plt_main.label },
		Todo			= { fg = plt_main.todo },
		
		["@function.builtin"]	= { fg = plt_main.fnc },
		["@variable"]				= { fg = plt_main.var },
		["@field"]              = { fg = plt_main.var },
		["@property"]           = { fg = plt_main.var },
		["@constant.builtin"]   = { fg = plt_main.yellow_lt },
		["@punctuation.bracket"]= { fg = plt_main.grey },
		["@keyword.return"]     = { fg = plt_main.kwd, italic = true },
		["@variable.builtin"]   = { fg = plt_main.blue },
	}

	for group, opts in pairs(colorize) do
		vim.api.nvim_set_hl(0, group, opts)
	end
end

return M 
