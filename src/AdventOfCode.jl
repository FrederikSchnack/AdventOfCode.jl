module AdventOfCode

    using BenchmarkTools
    using Printf    
   
    include("utilities.jl")

    include(joinpath(@__DIR__, "../solutions/2021/src/AdventOfCode21.jl"))
    include(joinpath(@__DIR__, "../solutions/2022/src/AdventOfCode22.jl"))
    include(joinpath(@__DIR__, "../solutions/2023/src/AdventOfCode23.jl"))
    include(joinpath(@__DIR__, "../solutions/2024/src/AdventOfCode24.jl"))
    include(joinpath(@__DIR__, "../solutions/2025/src/AdventOfCode25.jl"))
    include(joinpath(@__DIR__, "../solutions/2026/src/AdventOfCode26.jl"))
end
