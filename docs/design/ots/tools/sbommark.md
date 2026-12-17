## SbomMark

### Purpose

SbomMark (`DemaConsulting.SbomMark.MSBuild` and `DemaConsulting.SbomMark.Tool`) is chosen to give each of the
four shipped packages its software bill of materials (SBOM): a CycloneDX 1.6 and an SPDX 2.3 document that
describe the package, the components it contains, and the files it ships. Consumers of a package can use them
to inventory its dependencies and match them against vulnerability data. Shipped third-party packages whose
license review is complete carry reviewed concluded licenses (`SbomMarkConclude`) in the SBOMs.

### Features Used

- Generation of the SBOMs during `dotnet pack`, embedded in each package at
  `_manifest/cyclonedx_1.6/manifest.cdx.json` and `_manifest/spdx_2.3/manifest.spdx.json`
- Package verification (`sbommark verify`), which compares every file of a package with the files that its SBOM
  lists
- Conformance checking (`sbommark check --profile ntia-2021`), which evaluates an SBOM against the NTIA 2021
  minimum elements
- Built-in self-validation suite (`--validate`)
- Dependency reporting (`sbommark report`), which renders the shipped components of a package grouped by license
  for the build notes

### Integration Pattern

The MSBuild extension is a build-time package reference (`PrivateAssets="all"`) of each of the four shipped
projects, so it never becomes a dependency of a package. The projects set no SBOM identity or supplier
properties: the identity of an SBOM comes from the nuspec of its package, and its supplier defaults to the package
authors. Each project sets `SbomMarkConformance` to `ntia-2021`, so that `dotnet pack` evaluates the same
conformance profile as the CI gate. The projects of the Rendering, Avalonia and PropertyGrid packages
reference the core project, so their packages depend on the core package of the same version, and their SBOMs
list it as a component; none of them bundles a sibling project, so no project needs bundled assets or a list of
published projects. The Avalonia package carries an SBOM of its own that lists its designer and build tooling;
SbomMark merges it, classifies the merged components by delivery and labels them as asserted by the upstream SBOM
(`sbommark:delivery=upstream-asserted`), infers their suppliers from the upstream authors and reports the gaps of the
upstream data as SBM7308 warnings (`SbomMarkUpstreamConformance`, default `warn`). The projects record the reviewed
concluded licenses (`SbomMarkConclude`) of the shipped third-party packages and a stale review stays a warning
(`WarningsNotAsErrors`). The Avalonia project also names `sbom-decoration-skia.yaml`, which states the Adobe DNG SDK
license text and concludes the Skia native assets that bundle it, because SbomMark refuses a `LicenseRef-` in an
`SbomMarkConclude` item.

The `sbommark` command is also consumed as a dotnet tool restored from the tool manifest. The CI
build job runs `dotnet sbommark --validate --results artifacts/sbommark-self-validation-{os}.trx`
before the build. After `dotnet pack` it stages the packages in the `packages/` folder and, for each `.nupkg`
there (the symbol packages carry no SBOM), runs `dotnet sbommark verify <package>` and
`dotnet sbommark check <package> --profile ntia-2021`, which fail the build on any finding. A further
informational step runs `dotnet sbommark check <package> --profile bsi-tr-03183-2` for each package and never
fails the job. The build job also runs
`dotnet fileassert --results artifacts/fileassert-sbommark-{os}.trx sbommark`, which asserts that each of the four
packages contains both SBOMs and stores the results as OTS evidence. The `build-docs` job runs
`dotnet sbommark report` on each of the four packages that the Windows build produced and adds the four reports to
the build notes. Each invocation is a single process call with no persistent state.
