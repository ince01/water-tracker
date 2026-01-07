using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.System;

class WaterTrackerView extends WatchUi.View {
    private var _screenWidth as Number = 0;
    private var _screenHeight as Number = 0;
    private var _centerX as Number = 0;
    private var _centerY as Number = 0;

    function initialize() {
        View.initialize();
    }

    function onLayout(dc as Graphics.Dc) as Void {
        _screenWidth = dc.getWidth();
        _screenHeight = dc.getHeight();
        _centerX = _screenWidth / 2;
        _centerY = _screenHeight / 2;
    }

    function onUpdate(dc as Graphics.Dc) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var model = getModel();
        var current = model.getTodayTotal();
        var goal = model.getDailyGoal();
        var progress = model.getProgress();

        drawProgressArc(dc, progress);
        drawWaterInfo(dc, current, goal);
        drawQuickAddButtons(dc);
    }

    private function drawProgressArc(dc as Graphics.Dc, progress as Float) as Void {
        var radius = (_screenWidth < _screenHeight ? _screenWidth : _screenHeight) / 2 - 15;
        var arcWidth = 12;

        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.setPenWidth(arcWidth);
        dc.drawArc(_centerX, _centerY, radius, Graphics.ARC_CLOCKWISE, 90, -270);

        if (progress > 0) {
            dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_TRANSPARENT);
            var endAngle = 90 - (360 * progress);
            dc.drawArc(_centerX, _centerY, radius, Graphics.ARC_CLOCKWISE, 90, endAngle.toNumber());
        }
    }

    private function drawWaterInfo(dc as Graphics.Dc, current as Number, goal as Number) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);

        var currentText = current.toString() + " ml";
        dc.drawText(_centerX, _centerY - 25, Graphics.FONT_LARGE, currentText, Graphics.TEXT_JUSTIFY_CENTER);

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        var goalText = "/ " + goal.toString() + " ml";
        dc.drawText(_centerX, _centerY + 10, Graphics.FONT_SMALL, goalText, Graphics.TEXT_JUSTIFY_CENTER);

        var percent = ((current.toFloat() / goal.toFloat()) * 100).toNumber();
        var percentText = percent.toString() + "%";
        dc.drawText(_centerX, _centerY + 35, Graphics.FONT_TINY, percentText, Graphics.TEXT_JUSTIFY_CENTER);
    }

    private function drawQuickAddButtons(dc as Graphics.Dc) as Void {
        dc.setColor(Graphics.COLOR_DK_BLUE, Graphics.COLOR_TRANSPARENT);

        var buttonY = _screenHeight - 40;
        var leftX = _screenWidth / 4;
        var rightX = 3 * _screenWidth / 4;

        dc.fillCircle(leftX, buttonY, 20);
        dc.fillCircle(rightX, buttonY, 20);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(leftX, buttonY - 8, Graphics.FONT_XTINY, "250", Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(rightX, buttonY - 8, Graphics.FONT_XTINY, "500", Graphics.TEXT_JUSTIFY_CENTER);
    }
}
