import Toybox.WatchUi;

// Same shape as DiaperActions: append then requestUpdate. Circle taps use only that.
class FeedingActions {

    static function menuFeedingType(id) {
        if (id == :feedFood) {
            return 10;
        }
        if (id == :feedBreast) {
            return 9;
        }
        if (id == :feedLeft) {
            return 1;
        }
        if (id == :feedBottle) {
            return 3;
        }
        if (id == :feedRight) {
            return 2;
        }
        return null;
    }

    function appendAndRefresh(typeCode) {
        (new FeedingStore()).append(typeCode);
        WatchUi.requestUpdate();
    }

    function completeCircleTap(typeCode) {
        appendAndRefresh(typeCode);
    }

    function completeMenuFeeding(typeCode, fromSubmenu) {
        (new FeedingStore()).append(typeCode);
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
        if (fromSubmenu) {
            WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
        }
        WatchUi.requestUpdate();
        HapticHelper.subtleActionPulse();
    }
}
