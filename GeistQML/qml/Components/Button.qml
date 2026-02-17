import QtQuick
import QtQuick.Templates as T
import ".."

/*
*  ==========================================================================================
*
*  Custom Layout Logic for "Shadcn" Compatibility:
*
*  Unlike standard QML Controls, we explicitly handle borders and padding to emulate
*  CSS `box-sizing: border-box` and `background-clip: padding-box`.
*
*  Geometry Rules:
*  1. Button Size      = Total Area (including border)
*  2. Background Size  = Button Size - (2 * Border Width)
*  3. ContentItem Size = Background Size - (2 * Theme Padding)
*
*  Note: The `padding` property includes the border width to enforce Rule #3.
*
*  ==========================================================================================
*/

T.Button {
    id: control

    property int variant: Styles.ButtonVariant.Default
    property int size: Styles.ButtonSize.Default

    property var _style: Styles.buttonStyle(variant, size, hovered)

    implicitHeight: Globals.tw_9
    implicitWidth: implicitContentWidth + leftPadding + rightPadding

    // In QML Control, the `contentItem` is automatically resized to fit `availableWidth`,
    // which is calculated strictly as `width - padding`.
    // We explicitly include the border width here to emulate the CSS `border-box` model.
    // Since QML does not automatically subtract borders from the available content space,
    // this ensures the content doesn't stretch into or overlap the border area.
    horizontalPadding: background.border.width + Globals.tw_2_5
    verticalPadding: background.border.width

    // FIXME: Is it in effect?
    // spacing: Globals.tw_1_5

    contentItem: Text {
        text: control.text

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        color: Globals.theme.primaryForeground

        font.family: Globals.theme.fontFamily
        font.pixelSize: Globals.tw_text_sm.font_size
        font.weight: Font.Medium

        lineHeightMode: Text.FixedHeight
        lineHeight: Globals.tw_text_sm.line_height
    }

    background: Rectangle {
        color: Globals.theme.primary

        border.width: Globals.tw_border_1
        border.color: "transparent"

        // Using anchors here is safe and by design. It implicitly overrides the default
        // C++ background resizing logic (rendering `inset` properties ineffective).
        // This gives us manual control to simulate CSS `background-clip: padding-box`
        // via `anchors.margins`, ensuring the background color stops exactly at the border's inner edge.
        anchors.fill: parent
        anchors.margins: border.width

        radius: Globals.tw_rounded_md

        opacity: control.hovered ? 0.8 : 1.0

        Behavior on opacity {
            NumberAnimation {
                easing.type: Easing.BezierSpline
                easing.bezierCurve: [0.4, 0, 0.2, 1, 1, 1]
                duration: 150
            }
        }
    }

    readonly property FontInfo fontInfo: FontInfo {
        font: control.contentItem.font
    }

    function logFontInfo(info) {
        console.log("\n--- Font Details ---");
        console.log("Font:         " + info.font);
        console.log("Bold:         " + info.bold);
        console.log("Family:       " + info.family);
        console.log("FixedPitch:   " + info.fixedPitch);
        console.log("Italic:       " + info.italic);
        console.log("PixelSize:    " + info.pixelSize);
        console.log("PointSize:    " + info.pointSize);
        console.log("Style    :    " + info.style);
        console.log("StyleName:    " + info.styleName);
        console.log("Weight:       " + info.weight);
        console.log("--------------------\n");
    }

    Component.onCompleted: {
        console.log("Button Size:", width, height);
        console.log("Background Size:", background.width, background.height);
        console.log("Text Size:", contentItem.width, contentItem.height);
        logFontInfo(fontInfo);
    }
}
