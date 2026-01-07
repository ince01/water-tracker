using Toybox.WatchUi;
using Toybox.Graphics;

class WaterTrackerGlance extends WatchUi.GlanceView {

    function initialize() {
        GlanceView.initialize();
    }

    function onUpdate(dc as Graphics.Dc) as Void {
        var model = getModel();
        var current = model.getTodayTotal();
        var goal = model.getDailyGoal();
        var progress = model.getProgress();
        var percent = (progress * 100).toNumber();

        var width = dc.getWidth();
        var height = dc.getHeight();

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(5, height / 2 - 20, Graphics.FONT_GLANCE, "Water", Graphics.TEXT_JUSTIFY_LEFT);

        var infoText = current.toString() + "/" + goal.toString() + " ml (" + percent.toString() + "%)";
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(5, height / 2 + 5, Graphics.FONT_GLANCE_NUMBER, infoText, Graphics.TEXT_JUSTIFY_LEFT);

        var barWidth = width - 10;
        var barHeight = 4;
        var barY = height - 8;

        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.fillRectangle(5, barY, barWidth, barHeight);

        dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_TRANSPARENT);
        var filledWidth = (barWidth * progress).toNumber();
        dc.fillRectangle(5, barY, filledWidth, barHeight);
    }
}
