using Test

@testset "TagBot draft releases" begin
    workflow = replace(read(joinpath(@__DIR__, "..", ".github", "workflows", "TagBot.yml"), String), "\r\n" => "\n")

    @test occursin(r"(?m)^  workflow_dispatch:[ \t]*$", workflow)
    @test occursin(r"(?m)^    if: github\.event_name == 'workflow_dispatch' \|\| github\.actor == 'JuliaTagBot'[ \t]*$", workflow)
    @test occursin(r"(?m)^    environment: tagbot-release[ \t]*$", workflow)
    @test occursin(r"(?m)^      contents: write[ \t]*$", workflow)
    @test occursin(r"(?m)^      - uses: JuliaRegistries/TagBot@[0-9a-f]{40}(?:[ \t]+#.*)?[ \t]*$", workflow)
    @test occursin(r"(?m)^          token: \$\{\{ secrets\.TAGBOT_TOKEN \|\| secrets\.GITHUB_TOKEN \}\}[ \t]*$", workflow)
    @test occursin(r"(?m)^          ssh: \$\{\{ secrets\.DOCUMENTER_KEY \}\}[ \t]*$", workflow)
    @test occursin(r"(?m)^          draft: true[ \t]*$", workflow)
end
