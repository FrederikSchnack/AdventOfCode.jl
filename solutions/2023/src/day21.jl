module Day21
    using ..AdventOfCode23

    """
        day21()

    Solves the two puzzles of day 21. 
    """
    function day21(input::String = readInput(21))
        lines = split(input)
        n,m = length(lines[1]), length(lines)
        grid = [lines[i][j] for i in 1:n, j in 1:m]
        walls = findall(==('#'), grid)
        S = findfirst(==('S'), grid)

        s0 = flood_fill(S, walls, grid, 64)

        return [s0]
    end

    const dir = (CartesianIndex(1, 0), CartesianIndex(0, 1), CartesianIndex(-1, 0), CartesianIndex(0, -1))

    function count_steps(start::CartesianIndex{2}, walls::Vector{CartesianIndex{2}}, grid::Array{Char,2})

        not_visited = Tuple{Int, CartesianIndex{2}}[(0, start)]
        visited = Set{CartesianIndex{2}}()

        while !isempty(not_visited)
            s, curr = popfirst!(not_visited)

            if s == 64
                push!(visited, curr)
                continue
            end
            
            for d in dir
                next = curr + d
                (next in walls || !checkbounds(Bool, grid, next)) && continue
                push!(not_visited, (s+1, next))
            end

        end

        return length(visited)
    end

    using DataStructures

    function flood_fill(start::CartesianIndex{2}, walls::Vector{CartesianIndex{2}}, grid::Array{Char,2}, no::Int)
        not_visited = Tuple{Int, CartesianIndex{2}}[(0, start)]
        dists = Dict{CartesianIndex{2}, Int}()

        while !isempty(not_visited)
            s, curr = heappop!(not_visited)

            haskey(dists, curr) && continue
            dists[curr] = s

            s == no && continue
            
            for d in dir
                next = curr + d
                (next in walls || !checkbounds(Bool, grid, next)) && continue
                heappush!(not_visited, (s+1, next))
            end

        end

        return sum(iseven(v) for (_, v) in dists)
    end


end 

