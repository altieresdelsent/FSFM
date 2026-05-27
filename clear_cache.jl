cache_dir = joinpath(homedir(), ".julia", "compiled")
println("Clearing: ", cache_dir)
rm(cache_dir, recursive=true, force=true)
println("Cache cleared.")
