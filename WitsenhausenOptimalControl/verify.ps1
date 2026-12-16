param(
  [string]$Lean = "lean",
  [string]$Packages = "",
  [switch]$Smoke
)
$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$build = Join-Path $root ".check"
New-Item -ItemType Directory -Force (Join-Path $build "Witsenhausen") | Out-Null
$lp = @($build)
if ($Packages) {
  foreach ($p in @("mathlib","batteries","aesop","Qq","proofwidgets","importGraph","LeanSearchClient","plausible")) {
    $lp += Join-Path $Packages "$p/.lake/build/lib/lean"
  }
}
$originalPath = $env:LEAN_PATH
if ($originalPath) { $lp += $originalPath }
try {
$env:LEAN_PATH = $lp -join [IO.Path]::PathSeparator
$version = & $Lean --version
if ($LASTEXITCODE -or $version -notmatch 'version 4\.36\.0[, ]') { throw "Expected Lean 4.36.0, found $version" }
Write-Output $version
foreach ($n in "Core ValueSeries PosteriorGaussian Compactness ValueCharges OptimalExistence FiniteTables Theorem2_1 CodeDiscretization BinaryTreeSelection LeastAction GridTable OptimalStrategiesAndCost RationalTables PrefixSearch DyadicRounding RationalCutoffs GaussianCells WeightIdentity PolynomialDecoder DecoderBounds NumericalSolver VerifiedEntries NoiseWidth GaussianWidth NoisePrecision MassPrecision AdaptiveSolver Schedule CutoffBounds RadiusTransfer EntryTransfer OrderBounds Growth MeshGrowth NormIdentity NoiseGrowth SearchComplexity ConcreteSearchBound LocalGrowth ScheduledTruncation ScheduledGrid ScheduledSolution TableTransfer MeshTransfer OrderTransfer ScheduleTransfer Fallback PosteriorRepresentation PolicyUniqueness AllOptimalControls ExecutableSolution CostScale ScoreBits ScoreGrowth BitPrimitives BitSchedule BitBudget FirstControl IntegerEvaluation".Split(" ")) {
 $file="$root/Witsenhausen/$n.lean"
 $hash=(Get-FileHash $file).Hash
 Write-Output "$n $hash"
 & $Lean -j3 -R $root -o "$build/Witsenhausen/$n.olean" $file
 if ($LASTEXITCODE -or $hash -ne (Get-FileHash $file).Hash) {throw $n}
}
& $Lean -j3 -R $root "$root/Audit.lean"
if ($LASTEXITCODE) { exit $LASTEXITCODE }
if ($Smoke) { & $Lean -j3 -R $root "$root/Smoke.lean" }
exit $LASTEXITCODE
} finally {
  $env:LEAN_PATH = $originalPath
}
