module Day02
    using ..AdventOfCode26

    """
        day02()

    Solves the two puzzles of day 02. 
    """
    function day02(input::String = readInput(02))
        
        counter = Dict{Char, Int}()
        
        s0 = 0
        pos = 'r'
        for i in input
            s0 += dist(pos, i)
            haskey(counter, i) ? counter[i] += 1 : counter[i] = 1
            pos = i
        end

        s1 = 0
        pos = 'r'
        while !isempty(counter)
            next = pos

            for _ in 1:6
                haskey(counter, next) && break
                next = prev(next)
            end
            s1 += dist(pos, next)+6*(pop!(counter, next)-1)

            pos = next 
        end

        return [s0, s1]

    end

    const way = "roygbv"
    const value = Dict{Char, Int}('r' => 1, 'o' => 2, 'y' => 3, 'g' => 4, 'b' => 5, 'v' => 6)

    function dist(d1::Char, d2::Char) 
        dd = value[d2] - value[d1]
        (dd <= 0 ) ? (return dd+6) : (return dd )
    end
    
    function prev(pos::Char)
        way[mod1(value[pos]-1, length(way))]
    end
end 
