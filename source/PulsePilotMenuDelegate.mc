import Toybox.Lang;
import Toybox.WatchUi;

class PulsePilotMenuDelegate extends WatchUi.Menu2InputDelegate {
    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item as WatchUi.MenuItem) as Void {
        var id = item.getId();
        if (id == :pomodoro) {
            var view = new PomodoroView(null);
            WatchUi.pushView(view, new PomodoroDelegate(view), WatchUi.SLIDE_UP);
        } else if (id == :todoist) {
            WatchUi.pushView(new TodoistView(), null, WatchUi.SLIDE_UP);
        } else if (id == :clock) {
            WatchUi.pushView(new ClockView(), null, WatchUi.SLIDE_UP);
        }
    }
}
