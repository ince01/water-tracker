using Toybox.Application.Storage;
using Toybox.Time;
using Toybox.Time.Gregorian;

class WaterLogModel {
    private const STORAGE_KEY_TODAY = "today_intake";
    private const STORAGE_KEY_DATE = "current_date";
    private const STORAGE_KEY_HISTORY = "history";
    private const STORAGE_KEY_GOAL = "daily_goal";
    private const DEFAULT_GOAL = 2000;
    private const MAX_HISTORY_DAYS = 7;

    function initialize() {
        checkNewDay();
    }

    function getDailyGoal() as Number {
        var goal = Storage.getValue(STORAGE_KEY_GOAL);
        if (goal == null) {
            return DEFAULT_GOAL;
        }
        return goal as Number;
    }

    function setDailyGoal(goal as Number) as Void {
        Storage.setValue(STORAGE_KEY_GOAL, goal);
    }

    function getTodayTotal() as Number {
        checkNewDay();
        var total = Storage.getValue(STORAGE_KEY_TODAY);
        if (total == null) {
            return 0;
        }
        return total as Number;
    }

    function addWater(amount as Number) as Void {
        checkNewDay();
        var current = getTodayTotal();
        Storage.setValue(STORAGE_KEY_TODAY, current + amount);
    }

    function resetToday() as Void {
        Storage.setValue(STORAGE_KEY_TODAY, 0);
    }

    function getProgress() as Float {
        var total = getTodayTotal();
        var goal = getDailyGoal();
        if (goal == 0) {
            return 0.0f;
        }
        var progress = total.toFloat() / goal.toFloat();
        if (progress > 1.0f) {
            return 1.0f;
        }
        return progress;
    }

    function getHistory() as Array {
        var history = Storage.getValue(STORAGE_KEY_HISTORY);
        if (history == null) {
            return [] as Array;
        }
        return history as Array;
    }

    private function checkNewDay() as Void {
        var today = getTodayString();
        var storedDate = Storage.getValue(STORAGE_KEY_DATE);

        if (storedDate == null || !storedDate.equals(today)) {
            if (storedDate != null) {
                saveToHistory(storedDate as String, getTodayTotalRaw());
            }
            Storage.setValue(STORAGE_KEY_DATE, today);
            Storage.setValue(STORAGE_KEY_TODAY, 0);
        }
    }

    private function getTodayTotalRaw() as Number {
        var total = Storage.getValue(STORAGE_KEY_TODAY);
        if (total == null) {
            return 0;
        }
        return total as Number;
    }

    private function saveToHistory(date as String, amount as Number) as Void {
        var history = getHistory();
        var newEntry = {"date" => date, "amount" => amount};

        var newHistory = [newEntry] as Array;
        for (var i = 0; i < history.size() && i < MAX_HISTORY_DAYS - 1; i++) {
            newHistory.add(history[i]);
        }

        Storage.setValue(STORAGE_KEY_HISTORY, newHistory);
    }

    private function getTodayString() as String {
        var now = Time.now();
        var info = Gregorian.info(now, Time.FORMAT_SHORT);
        return info.year.format("%04d") + "-" + info.month.format("%02d") + "-" + info.day.format("%02d");
    }
}
