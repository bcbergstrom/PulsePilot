import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Time;
import Toybox.Timer;
import Toybox.WatchUi;

class PomodoroView extends WatchUi.View {
    private var _task as String?;
    private var _timer as Timer.Timer;
    private var _remaining as Number = 25 * 60;
    private var _endsAt as Number? = null;
    private var _isBreak as Boolean = false;

    function initialize(task as String?) {
        View.initialize();
        _task = task;
        _timer = new Timer.Timer();
    }

    function onShow() as Void {
        _timer.start(method(:tick), 1000, true);
        tick();
    }

    function onHide() as Void {
        _timer.stop();
    }

    function tick() as Void {
        var endsAt = _endsAt;
        if (endsAt != null) {
            _remaining = endsAt - Time.now().value();
            if (_remaining <= 0) {
                _remaining = 0;
                _endsAt = null;
            }
        }
        WatchUi.requestUpdate();
    }

    function toggle() as Void {
        tick();
        if (_endsAt != null) {
            _endsAt = null;
        } else {
            if (_remaining == 0) {
                _isBreak = !_isBreak;
                _remaining = _isBreak ? 5 * 60 : 25 * 60;
            }
            _endsAt = Time.now().value() + _remaining;
        }
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        Palette.clear(dc);
        var center = dc.getWidth() / 2;
        var middle = dc.getHeight() / 2;
        var align = Graphics.TEXT_JUSTIFY_CENTER;
        dc.setColor(_isBreak ? Palette.SAGE : Palette.CLAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(center, middle - 82, Graphics.FONT_MEDIUM, _isBreak ? "Break" : "Focus", align);
        dc.setColor(Palette.CREAM, Graphics.COLOR_TRANSPARENT);
        dc.drawText(center, middle - 40, Graphics.FONT_LARGE,
            (_remaining / 60).format("%02d") + ":" + (_remaining % 60).format("%02d"), align);
        dc.setColor(Palette.MUTED, Graphics.COLOR_TRANSPARENT);
        var task = _task;
        if (task != null) {
            var label = Graphics.fitTextToArea(task, Graphics.FONT_SMALL, dc.getWidth() - 90, 58, true);
            if (label != null) {
                dc.drawText(center, middle + 22, Graphics.FONT_SMALL, label, align);
            }
        }
        var action = _endsAt != null ? "START to pause" : "START to run";
        if (_remaining == 0) {
            action = _isBreak ? "START for focus" : "START for break";
        }
        dc.drawText(center, middle + 92, Graphics.FONT_SMALL, action, align);
    }
}

class PomodoroDelegate extends WatchUi.BehaviorDelegate {
    private var _view as PomodoroView;

    function initialize(view as PomodoroView) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    function onSelect() as Boolean {
        _view.toggle();
        return true;
    }
}
