import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.Timer;
import Toybox.WatchUi;

class ClockView extends WatchUi.View {
    private var _refresh as Timer.Timer;

    function initialize() {
        View.initialize();
        _refresh = new Timer.Timer();
    }

    function onShow() as Void {
        _refresh.start(method(:refresh), 1000, true);
    }

    function onHide() as Void {
        _refresh.stop();
    }

    function refresh() as Void {
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        Palette.clear(dc);
        var time = System.getClockTime();
        var hours = time.hour;
        var suffix = "";
        var hourFormat = "%02d";
        if (!System.getDeviceSettings().is24Hour) {
            suffix = hours < 12 ? "AM" : "PM";
            hours = hours % 12;
            if (hours == 0) {
                hours = 12;
            }
            hourFormat = "%d";
        }
        var center = dc.getWidth() / 2;
        var middle = dc.getHeight() / 2;
        var align = Graphics.TEXT_JUSTIFY_CENTER;
        dc.setColor(Palette.GOLD, Graphics.COLOR_TRANSPARENT);
        dc.drawText(center, middle - 70, Graphics.FONT_MEDIUM, "Clock", align);
        dc.setColor(Palette.CREAM, Graphics.COLOR_TRANSPARENT);
        dc.drawText(center, middle - 18, Graphics.FONT_LARGE,
            hours.format(hourFormat) + ":" + time.min.format("%02d") + ":" + time.sec.format("%02d"), align);
        dc.setColor(Palette.MUTED, Graphics.COLOR_TRANSPARENT);
        dc.drawText(center, middle + 54, Graphics.FONT_SMALL, suffix, align);
    }
}
