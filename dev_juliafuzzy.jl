# Setup FSFM to use local JuliaFuzzy workspace for testing
using Pkg

# This will update Manifest.toml to point to the local JuliaFuzzy repo
Pkg.develop(path="c:/Users/breec/altieres/workspace/github/JuliaFuzzy")

println("JuliaFuzzy now points to local workspace.")
println("To revert, run: using Pkg; Pkg.free(\"JuliaFuzzy\")")
