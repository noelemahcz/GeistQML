pragma Singleton

import QtQuick

QtObject {
    readonly property int tw_0_5: 2
    readonly property int tw_1: 4
    readonly property int tw_1_5: 6
    readonly property int tw_2: 8
    readonly property int tw_2_5: 10
    readonly property int tw_3: 12
    readonly property int tw_3_5: 14
    readonly property int tw_4: 16
    readonly property int tw_4_5: 18
    readonly property int tw_5: 20
    readonly property int tw_5_5: 22
    readonly property int tw_6: 24
    readonly property int tw_6_5: 26
    readonly property int tw_7: 28
    readonly property int tw_7_5: 30
    readonly property int tw_8: 32
    readonly property int tw_8_5: 34
    readonly property int tw_9: 36
    readonly property int tw_9_5: 38
    readonly property int tw_10: 40
    readonly property int tw_10_5: 42
    readonly property int tw_11: 44
    readonly property int tw_11_5: 46
    readonly property int tw_12: 48
    readonly property int tw_12_5: 50
    readonly property int tw_13: 52
    readonly property int tw_13_5: 54
    readonly property int tw_14: 56
    readonly property int tw_14_5: 58
    readonly property int tw_15: 60
    readonly property int tw_15_5: 62
    readonly property int tw_16: 64
    readonly property int tw_16_5: 66
    readonly property int tw_17: 68
    readonly property int tw_17_5: 70
    readonly property int tw_18: 72
    readonly property int tw_18_5: 74
    readonly property int tw_19: 76
    readonly property int tw_19_5: 78
    readonly property int tw_20: 80

    readonly property int tw_border_1: 1

    readonly property int tw_rounded_md: tw_1_5

    readonly property var tw_text_sm: Object.freeze({
        font_size: tw_3_5,
        line_height: tw_5
    })
    function alpha(color, a) {
        return Qt.rgba(color.r, color.g, color.b, a);
    }

    enum ButtonVariant {
        Default,
        Destructive,
        Outline,
        Secondary,
        Ghost,
        Link
    }

    enum ButtonSize {
        Default,
        Sm,
        Lg,
        Icon
    }
    function buttonStyle(variant, size, hovered) {
        // focus-visible:border-ring focus-visible:ring-ring/50 aria-invalid:ring-destructive/20
        // dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive
        // dark:aria-invalid:border-destructive/50 rounded-md border border-transparent bg-clip-padding
        // text-sm font-medium focus-visible:ring-3 aria-invalid:ring-3 [&_svg:not([class*='size-'])]:size-4
        const style = {
            backgroundColor: Globals.theme.background,
            textColor: Globals.theme.foreground,
            border: {
                width: tw_border_1,
                color: "transparent"
            },
            radius: tw_rounded_md,
            fontFamily: Globals.theme.fontFamily,
            fontSize: tw_text_sm.font_size,
            fontWeight: Font.Medium,
            lineHeight: tw_text_sm.line_height
        };

        switch (variant) {
        case ButtonVariant.Default:
            // bg-primary text-primary-foreground hover:bg-primary/80
            style.backgroundColor = hovered ? alpha(Globals.theme.primary, 0.8) : Globals.Theme.primary;
            style.textColor = Globals.theme.primaryForeground;
            break;
        case ButtonVariant.Destructive:
            break;
        case ButtonVariant.Outline:
            // border-border bg-background hover:bg-muted hover:text-foreground
            // dark:bg-input/30 dark:border-input dark:hover:bg-input/50
            // aria-expanded:bg-muted aria-expanded:text-foreground shadow-xs
            if (hovered) {
                style.backgroundColor = Globals.theme.muted;
            }
            style.border.color = Globals.theme.border;
            break;
        case ButtonVariant.Ghost:
            break;
        case ButtonVariant.Link:
            break;
        }

        switch (size) {
        case ButtonSize.Default:
            // h-9 gap-1.5 px-2.5 in-data-[slot=button-group]:rounded-md
            // has-data-[icon=inline-end]:pr-2 has-data-[icon=inline-start]:pl-2
            style.height = tw_9;
            style.spacing = tw_1_5;
            style.horizontalPadding = tw_2_5;
            break;
        }

        return style;
    }
}
