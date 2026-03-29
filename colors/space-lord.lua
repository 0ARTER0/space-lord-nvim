-- NOTE --
-- it can be great tutorial for a your own theme 
-- enjoy the theme :)

-- clear crrent theme
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
end

-- name for nvim internal memory
vim.g.colors_name = "space-lord"

-- Run the lua folder
require("space-lord").setup()
