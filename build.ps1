& dnx GitVersion.Tool --yes -- --output buildServer --config .\GitVersion.yml --update-project-files

$fullSemVer = (& dnx GitVersion.Tool --yes -- --show-variable FullSemVer)

Write-Output ""
Write-Host "Assemblies and packages will be versioned $fullSemVer" -ForegroundColor Green
Write-Output ""

dotnet pack .\nanoFramework.Tools.Hex2Dfu\nanoFramework.Tools.Hex2Dfu.csproj --configuration Release --output .\tool --runtime win-x86 --verbosity normal -p:Platform=x86