using Toybox.Attention;
using Toybox.Background;
using Toybox.System;
using Toybox.Application;
using Toybox.Time;
using Toybox.Time.Gregorian;

(:background)
class ReminderServiceDelegate extends System.ServiceDelegate {

    function initialize() {
        ServiceDelegate.initialize();
    }

    function onTemporalEvent() as Void {
        if (shouldSendReminder()) {
            sendDrinkReminder();
        }

        var reminderInterval = Application.Properties.getValue("reminderInterval");
        if (reminderInterval != null && reminderInterval > 0) {
            var interval = reminderInterval as Number;
            Background.registerForTemporalEvent(new Time.Duration(interval * 60 * 60));
        }
    }

    private function shouldSendReminder() as Boolean {
        var dndStart = Application.Properties.getValue("dndStartHour");
        var dndEnd = Application.Properties.getValue("dndEndHour");

        if (dndStart == null || dndEnd == null) {
            return true;
        }

        var now = Time.now();
        var info = Gregorian.info(now, Time.FORMAT_SHORT);
        var currentHour = info.hour;

        var startHour = dndStart as Number;
        var endHour = dndEnd as Number;

        if (startHour < endHour) {
            if (currentHour >= startHour && currentHour < endHour) {
                return false;
            }
        } else {
            if (currentHour >= startHour || currentHour < endHour) {
                return false;
            }
        }

        return true;
    }

    private function sendDrinkReminder() as Void {
        if (Attention has :vibrate) {
            var vibeData = [
                new Attention.VibeProfile(50, 200),
                new Attention.VibeProfile(0, 100),
                new Attention.VibeProfile(50, 200)
            ] as Array<Attention.VibeProfile>;
            Attention.vibrate(vibeData);
        }

        Background.requestApplicationWake("Time to drink water!");
    }
}
