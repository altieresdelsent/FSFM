using Pkg
println("Rebuilding Preferences...")
Pkg.build("Preferences")
println("Rebuilding LibExpat...")
Pkg.build("LibExpat")
println("Done.")
