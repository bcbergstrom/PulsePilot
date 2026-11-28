import Toybox.Graphics;
import Toybox.Lang;
import Toybox.SensorHistory;
import Toybox.WatchUi;

class PulsePilotView extends WatchUi.View {

    function initialize() {
        View.initialize();
    }

    function onLayout(dc as Dc) as Void {
        setLayout(Rez.Layouts.MainLayout(dc));
    }

    function onUpdate(dc as Dc) as Void {
        Palette.clear(dc);
        var valueLabel = findDrawableById("bodyBatteryValue") as WatchUi.Text;
        (findDrawableById("bodyBatteryTitle") as WatchUi.Text).setColor(Palette.SAGE);
        (findDrawableById("menuPrompt") as WatchUi.Text).setColor(Palette.MUTED);
        valueLabel.setColor(Palette.CREAM);
        var battery = readBodyBattery();
        if (battery == null) {
            valueLabel.setText(WatchUi.loadResource(Rez.Strings.bodyBatteryUnavailable) as String);
        } else {
            valueLabel.setText(battery.format("%d") + " / 100");
        }
        View.onUpdate(dc);
    }

    private function readBodyBattery() as Number? {
        if (!(Toybox has :SensorHistory) || !(SensorHistory has :getBodyBatteryHistory)) {
            return null;
        }

        try {
            var history = SensorHistory.getBodyBatteryHistory({
                :period => 1,
                :order => SensorHistory.ORDER_NEWEST_FIRST
            });
            var sample = history.next();
            if (sample != null) {
                var data = sample.data;
                if (data != null && data >= 0 && data <= 100) {
                    return data.toNumber();
                }
            }
        } catch (ex instanceof Lang.Exception) {
            // The device may temporarily be unable to provide sensor history.
        }

        return null;
    }
}
