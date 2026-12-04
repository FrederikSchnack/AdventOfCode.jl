module Day04
    using ..AdventOfCode26

    """
        day04()

    Solves the two puzzles of day 04. 
    """
    function day04(input::String = readInput(04))

        codes = split(input, "\n")
        s0 = 0
        for l in codes
            s0 += check_code(l)
        end

        s1 = check_code(prod(codes))

        return [s0, s1]
    end

    function check_code(code::AbstractString)

        for k in 1:length(code)
            check_patern(code, k) && (return k)
        end
    end

    function check_patern(code::AbstractString, k::Int)
        for group in 1:k        
            s = '?'
            for i in group:k:length(code)
                    c = code[i]
                    c == '?' && continue
                    s == '?' && (s = c)
                    s != c && (return false)
            end
        end

        return true
    end

end 

