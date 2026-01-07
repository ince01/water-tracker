using Toybox.WatchUi;
using Toybox.System;

class WaterTrackerDelegate extends WatchUi.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onSelect() as Boolean {
        showMainMenu();
        return true;
    }

    function onMenu() as Boolean {
        showMainMenu();
        return true;
    }

    function onTap(clickEvent as WatchUi.ClickEvent) as Boolean {
        var coords = clickEvent.getCoordinates();
        var x = coords[0];
        var y = coords[1];

        var screenWidth = System.getDeviceSettings().screenWidth;
        var screenHeight = System.getDeviceSettings().screenHeight;
        var buttonY = screenHeight - 40;

        if (y > buttonY - 25 && y < buttonY + 25) {
            if (x < screenWidth / 2) {
                addWater(250);
                return true;
            } else {
                addWater(500);
                return true;
            }
        }

        return false;
    }

    function onKey(keyEvent as WatchUi.KeyEvent) as Boolean {
        var key = keyEvent.getKey();

        if (key == WatchUi.KEY_UP) {
            addWater(250);
            return true;
        } else if (key == WatchUi.KEY_DOWN) {
            addWater(500);
            return true;
        }

        return false;
    }

    private function addWater(amount as Number) as Void {
        getModel().addWater(amount);
        WatchUi.requestUpdate();
    }

    private function showMainMenu() as Void {
        var menu = new WatchUi.Menu2({:title => "Water Tracker"});
        menu.addItem(new WatchUi.MenuItem("Add 250ml", null, :add250, null));
        menu.addItem(new WatchUi.MenuItem("Add 500ml", null, :add500, null));
        menu.addItem(new WatchUi.MenuItem("Custom Amount", null, :custom, null));
        menu.addItem(new WatchUi.MenuItem("History", null, :history, null));
        menu.addItem(new WatchUi.MenuItem("Reset Today", null, :reset, null));

        WatchUi.pushView(menu, new MainMenuDelegate(), WatchUi.SLIDE_UP);
    }
}

class MainMenuDelegate extends WatchUi.Menu2InputDelegate {

    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item as WatchUi.MenuItem) as Void {
        var id = item.getId();

        if (id == :add250) {
            getModel().addWater(250);
            WatchUi.popView(WatchUi.SLIDE_DOWN);
        } else if (id == :add500) {
            getModel().addWater(500);
            WatchUi.popView(WatchUi.SLIDE_DOWN);
        } else if (id == :custom) {
            showCustomAmountPicker();
        } else if (id == :history) {
            WatchUi.pushView(new HistoryView(), new HistoryDelegate(), WatchUi.SLIDE_LEFT);
        } else if (id == :reset) {
            getModel().resetToday();
            WatchUi.popView(WatchUi.SLIDE_DOWN);
        }

        WatchUi.requestUpdate();
    }

    private function showCustomAmountPicker() as Void {
        var picker = new WatchUi.NumberPicker(
            WatchUi.NUMBER_PICKER_SIZE_4,
            [0, 5, 0, 0] as Array<Number>,
            {:digit0Interval => 1}
        );
        WatchUi.pushView(picker, new CustomAmountDelegate(), WatchUi.SLIDE_UP);
    }
}

class CustomAmountDelegate extends WatchUi.NumberPickerDelegate {

    function initialize() {
        NumberPickerDelegate.initialize();
    }

    function onNumberPicked(value as Number) as Void {
        if (value > 0) {
            getModel().addWater(value);
        }
        WatchUi.popView(WatchUi.SLIDE_DOWN);
        WatchUi.popView(WatchUi.SLIDE_DOWN);
        WatchUi.requestUpdate();
    }

    function onCancel() as Boolean {
        WatchUi.popView(WatchUi.SLIDE_DOWN);
        return true;
    }
}
