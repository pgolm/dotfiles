# Remove the entry previously stored in fish_user_paths, which precedes PATH.
set -l cargo_index (contains --index -- ~/.cargo/bin $fish_user_paths)
if set -q cargo_index[1]
    set --erase fish_user_paths[$cargo_index]
end

# Keep mise shims ahead of rustup proxies.
fish_add_path --path --append --move ~/.cargo/bin
