package PlexusRendering_PlexusRenderer {
    private import SoftwareItemMetadata::*;

    part def PlexusRenderer {
        doc /* Public entry point that renders a page to a PNG image or file according to render options. */

        metadata info : SoftwareInfo {
            sourceFiles = ("src/DemaConsulting.Plexus.Rendering/PlexusRenderer.cs", "src/DemaConsulting.Plexus.Rendering/RenderOptions.cs");
            testFiles = ("test/DemaConsulting.Plexus.Rendering.Tests/PlexusRendererTests.cs", "test/DemaConsulting.Plexus.Rendering.Tests/WireStyleRenderingTests.cs", "test/DemaConsulting.Plexus.Rendering.Tests/NodeStyleRenderingTests.cs");
            designFiles = ("docs/design/plexus-rendering/plexus-renderer.md");
            verificationFiles = ("docs/verification/plexus-rendering/plexus-renderer.md");
            requirementFiles = ("docs/reqstream/plexus-rendering/plexus-renderer.yaml");
        }
    }

    // Renders onto a CanvasNet surface and encodes it as PNG
    dependency PlexusRenderer to OtsDependencies::CanvasNet;
}
