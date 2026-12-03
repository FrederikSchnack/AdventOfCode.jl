module Day03
    using ..AdventOfCode26

    """
        day03()

    Solves the two puzzles of day 03. 
    """
    function day03(input::String = readInput(03))

        forest = Vector{Complex{Int}}()
        n = fill_forest(forest, input)
        
        s0 = 0
        s1 = 0

        while !isempty(forest)
            a = popfirst!(forest)
            
            for b in forest
                d = b-a
                (abs(d) > n) && continue


                if b + im*d in forest
                    if a + im*d in forest
                        
                        d.im == 0 ?  (s0 += 1) : (s1 += 1)

                        continue
                    end
                end
            end
        end

        return [s0, s0+s1]
    end


    function fill_forest(forest, input)
        r = 1
        c = 1
        for t in input 
            if t == '\n'
                r +=1
                c = 1
            elseif t == '.'
                c +=1
            elseif t == '#'
                push!(forest, r + c*im) 
                c += 1
            end
        end

        return r
    end

end
