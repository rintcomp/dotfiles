local autopairs = require("nvim-autopairs")

autopairs.setup({
  check_ts = true, 
  fast_wrap = {
    map = "<M-e>",  
    chars = { '{', '[', '(', '"', "'", '`' },
    pattern = [=[[%'%"%>%]%)%}%,]]=],
    offset = 0,
    end_key = "$",
    keys = "qwertyuiopzxcvbnmasdfghjkl",
    check_comma = true,
    highlight = "Search",
    highlight_grey = "Comment"
  },
})

