import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

module Palette {
    const BACKGROUND = 0x29231F;
    const CREAM = 0xF4EFE4;
    const MUTED = 0xC9BBA9;
    const SAGE = 0xAEC2A2;
    const CLAY = 0xDEAD99;
    const GOLD = 0xE6C58A;
    const FOCUS = 0x45372E;

    function clear(dc as Dc) as Void {
        dc.setColor(CREAM, BACKGROUND);
        dc.clear();
        dc.setColor(CREAM, Graphics.COLOR_TRANSPARENT);
    }
}

class PaletteMenuItem extends WatchUi.CustomMenuItem {
    private var _label as String;
    private var _color as Number;

    function initialize(id as Object, label as String, color as Number) {
        CustomMenuItem.initialize(id, {});
        _label = label;
        _color = color;
    }

    function draw(dc as Dc) as Void {
        if (isFocused()) {
            dc.setColor(_color, Palette.FOCUS);
            dc.clear();
        }

        dc.setColor(_color, Graphics.COLOR_TRANSPARENT);
        var label = Graphics.fitTextToArea(_label, Graphics.FONT_SMALL, dc.getWidth() - 116, dc.getHeight(), true);
        if (label != null) {
            dc.drawText(dc.getWidth() / 2, dc.getHeight() / 2, Graphics.FONT_SMALL, label,
                Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
        }
    }
}
