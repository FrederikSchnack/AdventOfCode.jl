module Day01
    using ..AdventOfCode26

    """
        day01()

    Solves the two puzzles of day 01. 
    """
    function day01(input::String = readInput(01))

        ids = Dict{Int, Int}()

        for i in eachmatch(r"\d+", input)
            id = parse(Int, i.match)
            haskey(ids, id) ? ids[id] += 1 : ids[id] = 1
        end

        p = sort!(collect(keys(ids)), lt=(a,b)-> ids[a] < ids[b])
        
        s0 = prod(p[end-2:end])
        s1 = prod(p[1:3])

        return [s0, s1]
    end
end 

