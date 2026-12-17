using Test
using JustSayItRecipes

@testset "JustSayIt is optional" begin
    @test Base.identify_package(Base.PkgId(JustSayItRecipes), "JustSayIt") === nothing
    @test all(pkg.name != "JustSayIt" for pkg in keys(Base.loaded_modules))
end
