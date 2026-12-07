module Day06
    using ..AdventOfCode26

    """
        day06()

    Solves the two puzzles of day 06. 
    """
    function day06(input::String = readInput(06))
        net = Dict{Int, Vector{Int}}()
        for l in split(input, "\n")
            i = [parse(Int, m.captures[1]) for m in eachmatch(r"(\d+)", l)]
            haskey(net, i[1]) ? append!(net[i[1]], i[2:end]) : net[i[1]] = i[2:end]

            for j in i[2:end]
                haskey(net, j) ? append!(net[j], i[1:1]) : net[j] = i[1:1]
            end
        end

        corners = findall(x->length(x)==2, net)
        distances = [bfs(c, net) for c in corners]
        p = sortperm([distances[1][c] for c in corners])

        s0 = argmin(x -> (maximum(d[x] for d in distances)), keys(net))


        trafo = Dict(1 => (47,30), 2 => (29, 59), 3 => (56, 35))
        offset, flip, o = check_offset(trafo, corners, distances[p])

        s1 = coord_sys(2026, corners, distances[p], flip, o) .+ offset

        return [s0, s1]
    end

    function bfs(start::Int, net::Dict{Int, Vector{Int}})

        Q = [(0,start)]
        dist = Dict{Int, Int}(start => 0)

        while !isempty(Q)
            v,q = popfirst!(Q)
            for k in net[q]
                if !haskey(dist, k)
                    dist[k] = v+1
                    push!(Q, (v+1, k))
                end
            end
        end

        return dist
    end

    function coord_sys(p::Int, corners::Vector{Int}, distances::Vector{Dict{Int, Int}}, flip::Bool, o::Int)
        dx = o * distances[1][corners[2]]
        dc1 = distances[1][p]
        dc2 = distances[2][p]
        x = (dc1-dc2+dx)÷ 2
        y = (dc1+dc2-dx)÷2

        flip ? (return (y, x)) : (return (x,y))
    end

    function check_offset(trafo::Dict{Int, Tuple{Int, Int}}, corners::Vector{Int}, distances::Vector{Dict{Int, Int}})

        for flip in [true, false]
            for o in [-1, 1]
                if allequal(coord_sys(k, corners, distances, flip, o) .- trafo[k] for k in keys(trafo))
                    offset = trafo[1] .- coord_sys(1, corners, distances, flip, o)
                    return offset, flip, o
                end
            end
        end
    end

end 

