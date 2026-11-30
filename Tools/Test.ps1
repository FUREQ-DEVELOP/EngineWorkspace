param([ValidateSet('Debug','Release')][string]$Configuration = 'Debug')
$ErrorActionPreference = 'Stop'
$root = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$projects = @(
    'Runtime/GameEngine/Tests/Aeris.Engine.Tests/Aeris.Engine.Tests.csproj',
    'Hub/Tests/Aeris.Packages.Tests/Aeris.Packages.Tests.csproj'
)
foreach ($project in $projects) {
    dotnet run --project (Join-Path $root $project) -c $Configuration
    if ($LASTEXITCODE -ne 0) { throw "Aeris test failed: $project" }
}
Write-Output 'Aeris scene and project-local package tests passed.'
