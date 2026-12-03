#!/bin/sh
# Runs every tests/test_*.cs as a standalone program (run inside the container).
# A test passes if it exits 0 and fails if it exits non-zero.
status=0
for f in tests/test_*.cs; do
  [ -e "$f" ] || continue
  echo "== $f"
  d=$(mktemp -d)
  cp "$f" "$d/Program.cs"
  printf '<Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType><TargetFramework>net9.0</TargetFramework><ImplicitUsings>enable</ImplicitUsings></PropertyGroup></Project>' > "$d/test.csproj"
  DOTNET_CLI_TELEMETRY_OPTOUT=1 dotnet run --project "$d" --verbosity quiet || status=1
done
exit $status
