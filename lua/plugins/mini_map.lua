return {
  {
    "wfxr/minimap.vim",
    run = "cargo install --locked code-minimap",
    config = function()
      vim.g.minimap_width = 10
      vim.g.minimap_scale = 0.5
      vim.g.minimap_auto_start = 1
      vim.g.minimap_git_colors = 1 
      vim.g.minimap_block_chars = 1
      vim.g.minimap_update_interval = 100
    end
  }
}
