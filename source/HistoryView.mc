using Toybox.WatchUi;
using Toybox.Graphics;

class HistoryView extends WatchUi.View {
    private var _history as Array = [];

    function initialize() {
        View.initialize();
        _history = getModel().getHistory();
    }

    function onLayout(dc as Graphics.Dc) as Void {
    }

    function onUpdate(dc as Graphics.Dc) as Void {
        var width = dc.getWidth();
        var height = dc.getHeight();

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(width / 2, 15, Graphics.FONT_SMALL, "History", Graphics.TEXT_JUSTIFY_CENTER);

        if (_history.size() == 0) {
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(width / 2, height / 2, Graphics.FONT_SMALL, "No history yet", Graphics.TEXT_JUSTIFY_CENTER);
            return;
        }

        var goal = getModel().getDailyGoal();
        var startY = 45;
        var rowHeight = 25;
        var barMaxWidth = width - 100;

        for (var i = 0; i < _history.size() && i < 6; i++) {
            var entry = _history[i] as Dictionary;
            var date = entry["date"] as String;
            var amount = entry["amount"] as Number;

            var y = startY + (i * rowHeight);

            var shortDate = date.substring(5, 10);
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(5, y, Graphics.FONT_XTINY, shortDate, Graphics.TEXT_JUSTIFY_LEFT);

            var barX = 55;
            var barWidth = ((amount.toFloat() / goal.toFloat()) * barMaxWidth).toNumber();
            if (barWidth > barMaxWidth) {
                barWidth = barMaxWidth;
            }

            dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.fillRectangle(barX, y + 2, barMaxWidth, 12);

            if (amount >= goal) {
                dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
            } else {
                dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_TRANSPARENT);
            }
            dc.fillRectangle(barX, y + 2, barWidth, 12);

            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.drawText(width - 5, y, Graphics.FONT_XTINY, amount.toString(), Graphics.TEXT_JUSTIFY_RIGHT);
        }
    }
}

class HistoryDelegate extends WatchUi.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onBack() as Boolean {
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
        return true;
    }
}
