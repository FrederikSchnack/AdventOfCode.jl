module Day08
    using ..AdventOfCode26
    using Memoize

    """
        day08()

    Solves the two puzzles of day 08. 
    """
    function day08(input::String = readInput(08))
        m = match(r"Seed: (\w+)\nPassword start: (\d+)\nPassword length: (\d+)", input).captures
        seed = m[1]
        start = parse(Int, m[2])
        len = parse(Int, m[3])-1

        s0 = prod(count_back(seed, k) for k in start:start+len)

        start += 100000000000000
        s1 = prod(count_back(seed, k) for k in start:start+len)

        return [s0, s1]
    end


    function count_back(seed::AbstractString, pos::Int)
        n = length(seed)

        pos <= n && return seed[pos]

        block = ceil(Int, -1/2 + sqrt(1/4 + 2*(pos - n)))
        lower_ind = Int(((block-1)*block)/2 + 1)

        within_block = pos-n-lower_ind+1
        new_pos = 2*block-within_block

        return count_back(seed, new_pos)
    end

end 
