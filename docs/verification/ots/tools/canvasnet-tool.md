## CanvasNet Tool Verification

### Verification Approach

CanvasNet is verified by its self-validation. The CI build-docs job runs
`dotnet canvasnet --validate --results artifacts/canvasnet-self-validation.trx` before the first document is
compiled, which exercises the built-in test suite and records the results for ReqStream. The job then runs
`pwsh docs/images/render-hero.ps1 -Check`, which uses the render and compare features on the real hero image: it
draws `docs/images/hero.svg` again and compares it with the committed `hero.png`, failing the build when they
differ. A passing job is evidence that both features work against the repository's own drawing.

### Test Environment

The CI build-docs job (Windows) with the tool restored from the tool manifest.

### Acceptance Criteria

- The self-validation step exits with code 0 and every named test passes.
- The requirement `Plexus-OTS-CanvasNetTool-Render` is linked to its named tests in the ReqStream trace matrix.

### Test Scenarios

**SVG rendering**: CanvasNet shall render to SVG. This scenario is confirmed by `CanvasNetTool_RenderSvg`.

**PNG rendering**: CanvasNet shall render to PNG. This scenario is confirmed by `CanvasNetTool_RenderPng`.

**Image comparison**: CanvasNet shall compare two images against thresholds. This scenario is confirmed by
`CanvasNetTool_Compare`.
