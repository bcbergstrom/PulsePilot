import Toybox.Lang;
import Toybox.WatchUi;

class PulsePilotDelegate extends WatchUi.BehaviorDelegate {
    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onMenu() as Boolean {
        var menu = new WatchUi.CustomMenu(72, Palette.BACKGROUND, {});
        menu.addItem(new PaletteMenuItem(:pomodoro, "Pomodoro", Palette.CLAY));
        menu.addItem(new PaletteMenuItem(:todoist, "Todoist", Palette.SAGE));
        menu.addItem(new PaletteMenuItem(:clock, "Clock", Palette.GOLD));
        WatchUi.pushView(menu, new PulsePilotMenuDelegate(), WatchUi.SLIDE_UP);
        return true;
    }
}
