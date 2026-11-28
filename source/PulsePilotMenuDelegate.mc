import Toybox.Lang;
import Toybox.WatchUi;

class PulsePilotMenuDelegate extends WatchUi.MenuInputDelegate {
    function initialize() {
        MenuInputDelegate.initialize();
    }

    function onMenuItem(item as Symbol) as Void {
        if (item == :pomodoro) {
            var view = new PomodoroView(null);
            WatchUi.pushView(view, new PomodoroDelegate(view), WatchUi.SLIDE_UP);
        } else if (item == :todoist) {
            WatchUi.pushView(new TodoistView(), null, WatchUi.SLIDE_UP);
        }
    }
}
