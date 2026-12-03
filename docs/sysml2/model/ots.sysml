package OtsDependencies {
    private import SoftwareItemMetadata::*;

    doc /* Off-the-shelf (OTS) runtime libraries that the Plexus packages reference and ship with. */

    part def CanvasNet {
        doc /* DemaConsulting.CanvasNet and DemaConsulting.CanvasNet.Svg: 2D drawing, text, SVG rasterization and PNG encoding used by the headless renderer. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/canvasnet.md");
            verificationFiles = ("docs/verification/ots/canvasnet.md");
            requirementFiles = ("docs/reqstream/ots/canvasnet.yaml");
        }
    }
    part def Avalonia {
        doc /* Avalonia UI framework (including Avalonia.Headless for tests): controls, drawing context, input and clipboard used by the editor control and the property grid. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/avalonia.md");
            verificationFiles = ("docs/verification/ots/avalonia.md");
            requirementFiles = ("docs/reqstream/ots/avalonia.yaml");
        }
    }
    part def SvgSkia {
        doc /* Svg.Controls.Skia.Avalonia: converts SVG text to Avalonia images for node icons in the editor control. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/svg-skia.md");
            verificationFiles = ("docs/verification/ots/svg-skia.md");
            requirementFiles = ("docs/reqstream/ots/svg-skia.yaml");
        }
    }}
