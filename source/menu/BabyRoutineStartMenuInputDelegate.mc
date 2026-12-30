import Toybox.WatchUi;

// Start submenu: Left / Bottle / Right (reference app lists these as primary menu items).
class BabyRoutineStartMenuInputDelegate extends WatchUi.Menu2InputDelegate {

    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item) {
        var feedingType = FeedingActions.menuFeedingType(item.getId());
        if (feedingType != null) {
            (new FeedingActions()).completeMenuFeeding(feedingType, true);
            return;
        }

        WatchUi.popView(WatchUi.SLIDE_DOWN);
    }
}
