using AdventOfCode.AdventOfCode26

@testset "Day 01" begin
    @test AdventOfCode26.Day01.day01() == [128108430, 511511116]
end

@testset "Day 02" begin
    @test AdventOfCode26.Day02.day02() == [3969, 6463]
end

@testset "Day 03" begin
    @test AdventOfCode26.Day03.day03() == [294, 1317]
end

@testset "Day 04" begin
    @test AdventOfCode26.Day04.day04() == [8023, 1524]
end

@testset "Day 05" begin
    @test AdventOfCode26.Day05.day05() == [23672, 40676585]
end

@testset "Day 06" begin
    @test AdventOfCode26.Day06.day06() == [1625, (27, 54)]
end

@testset "Day 07" begin
    @test AdventOfCode26.Day07.day07() == [(12663, 19080), (17132,18989)]
end

@testset "Day 08" begin
    @test AdventOfCode26.Day08.day08() == ["sgpnwrsgjdgpdrsg", "wrrdpgjdnwgsgjdn"]
end
