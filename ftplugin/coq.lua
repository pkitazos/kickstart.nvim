-- Replaces Coqtail's ftplugin, which warns about Python because init.lua sets
-- g:coqtail_supported = 0. Keeps the parts that don't need Python.
vim.b.did_ftplugin = 1

vim.bo.commentstring = '(*%s*)'
vim.bo.comments = 'srn:(*,mb:*,ex:*)'
vim.opt_local.formatoptions:remove { 't', 'r', 'o' }
vim.opt_local.formatoptions:append 'cql'
vim.bo.suffixesadd = '.v'

-- [[ ]] jump between commands, [] ][ between proofs
local motions = {
  ['[['] = { 'command', 'Wb' },
  [']]'] = { 'command', 'W' },
  ['[]'] = { 'proof', 'Wb' },
  [']['] = { 'proof', 'W' },
}
for lhs, m in pairs(motions) do
  for mode, vis in pairs { n = 0, x = 1 } do
    local rhs = (":<C-u>call coqtail#search#%s('%s', v:count1, %d)<CR>"):format(m[1], m[2], vis)
    vim.keymap.set(mode, lhs, rhs, { buffer = true, silent = true })
  end
end
