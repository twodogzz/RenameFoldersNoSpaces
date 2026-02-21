Get-ChildItem -Path "E:\SoftwareProjects" -Directory | ForEach-Object {
    $newName = $_.Name -replace ' ', '_'
    if ($_.Name -ne $newName) {
        Rename-Item -Path $_.FullName -NewName $newName
    }
}
