using Toybox.Application;
using Toybox.WatchUi;
using Toybox.Background;
using Toybox.System;

var waterModel as WaterLogModel?;

class WaterTrackerApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Dictionary?) as Void {
        waterModel = new WaterLogModel();
        registerBackgroundEvents();
    }

    function onStop(state as Dictionary?) as Void {
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [new WaterTrackerView(), new WaterTrackerDelegate()] as [Views, InputDelegates];
    }

    function getGlanceView() as [GlanceView] or [GlanceView, GlanceViewDelegate] or Null {
        return [new WaterTrackerGlance()] as [GlanceView];
    }

    function getServiceDelegate() as [ServiceDelegate] {
        return [new ReminderServiceDelegate()] as [ServiceDelegate];
    }

    function onSettingsChanged() as Void {
        WatchUi.requestUpdate();
    }

    private function registerBackgroundEvents() as Void {
        var reminderInterval = Application.Properties.getValue("reminderInterval");
        if (reminderInterval != null && reminderInterval > 0) {
            var interval = reminderInterval as Number;
            Background.registerForTemporalEvent(new Time.Duration(interval * 60 * 60));
        } else {
            Background.deleteTemporalEvent();
        }
    }
}

function getApp() as WaterTrackerApp {
    return Application.getApp() as WaterTrackerApp;
}

function getModel() as WaterLogModel {
    if (waterModel == null) {
        waterModel = new WaterLogModel();
    }
    return waterModel as WaterLogModel;
}
