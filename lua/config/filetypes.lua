vim.filetype.add({
    pattern = {
        [".*/templates/.*%.html"] = function(path, bufnr)
        local root = vim.fs.root(bufnr, { "manage.py" })
        if root then
            return "htmldjango"
            end
            end,
    },
})
