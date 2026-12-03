package PlexusAvalonia_PlexusIcons {
    private import SoftwareItemMetadata::*;

    part def PlexusIcons {
        doc /* Converts host SVG icons to cached Avalonia images, tolerating malformed SVG. */

        metadata info : SoftwareInfo {
            sourceFiles = ("src/DemaConsulting.Plexus.Avalonia/PlexusIcons.cs");
            testFiles = ("test/DemaConsulting.Plexus.Avalonia.Tests/PlexusIconsTests.cs");
            designFiles = ("docs/design/plexus-avalonia/plexus-icons.md");
            verificationFiles = ("docs/verification/plexus-avalonia/plexus-icons.md");
            requirementFiles = ("docs/reqstream/plexus-avalonia/plexus-icons.yaml");
        }
    }

    // Produces Avalonia images
    dependency PlexusIcons to OtsDependencies::Avalonia;

    // Converts SVG text with Svg.Controls.Skia.Avalonia
    dependency PlexusIcons to OtsDependencies::SvgSkia;
}
