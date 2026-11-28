import Toybox.Application;
import Toybox.Communications;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class TodoistView extends WatchUi.View {
    private var _status as String = "Loading tasks...";
    private var _requested as Boolean = false;
    private var _visible as Boolean = false;

    function initialize() {
        View.initialize();
    }

    function onShow() as Void {
        _visible = true;
        if (_requested) {
            return;
        }

        _requested = true;
        var token = Application.Properties.getValue("todoistToken");
        if (!(token instanceof String) || token.length() == 0) {
            _status = "Add your Todoist token\nin Connect IQ settings";
            return;
        }

        try {
            Communications.makeWebRequest(
                "https://api.todoist.com/api/v1/tasks",
                {"limit" => 10},
                {
                    :method => Communications.HTTP_REQUEST_METHOD_GET,
                    :headers => {"Authorization" => "Bearer " + token},
                    :responseType => Communications.HTTP_RESPONSE_CONTENT_TYPE_JSON
                },
                method(:onTasks)
            );
        } catch (ex instanceof Lang.Exception) {
            _status = "Todoist is unavailable";
        }
    }

    function onHide() as Void {
        _visible = false;
    }

    function onTasks(code as Number, response as Dictionary?) as Void {
        if (!_visible) {
            return;
        }

        if (code == 401 || code == 403) {
            _status = "Check your Todoist token";
        } else if (code != 200 || response == null || !(response["results"] instanceof Array)) {
            _status = "Could not load tasks";
        } else {
            var tasks = response["results"] as Array;
            var menu = new WatchUi.CustomMenu(80, Palette.BACKGROUND, {});
            var hasTasks = false;
            for (var index = 0; index < tasks.size(); index++) {
                var task = tasks[index];
                if (task instanceof Dictionary && task["content"] instanceof String) {
                    var title = task["content"] as String;
                    menu.addItem(new PaletteMenuItem(title, title, Palette.SAGE));
                    hasTasks = true;
                }
            }
            if (hasTasks) {
                WatchUi.switchToView(menu, new TodoistTaskDelegate(), WatchUi.SLIDE_IMMEDIATE);
                return;
            }
            _status = "No open tasks";
        }
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        Palette.clear(dc);
        dc.setColor(Palette.SAGE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(dc.getWidth() / 2, dc.getHeight() / 2, Graphics.FONT_SMALL, _status,
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
    }
}

class TodoistTaskDelegate extends WatchUi.Menu2InputDelegate {
    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item as WatchUi.MenuItem) as Void {
        var view = new PomodoroView(item.getId() as String);
        WatchUi.pushView(view, new PomodoroDelegate(view), WatchUi.SLIDE_UP);
    }
}
