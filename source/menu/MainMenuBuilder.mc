import Toybox.System;
import Toybox.WatchUi;

// Builds Garmin-native Menu2 lists (same pattern as breastfeed-tracker MainMenuBuilder).
class MainMenuBuilder {

    static function buildMainMenu(screen) {
        var title = "Menu";
        if (screen == 1) {
            title = "Feeding";
        } else if (screen == 2) {
            title = "Diaper";
        } else if (screen == 3) {
            title = "Sleep";
        }

        var menu = new WatchUi.Menu2({ :title => title });
        var usesTouch = System.getDeviceSettings().isTouchScreen;

        if (screen == 1) {
            if (!usesTouch) {
                _addFeedingItems(menu);
            }
            menu.addItem(new MenuItem("Undo last", null, :undoLast, {}));
            if (usesTouch) {
                menu.addItem(new MenuItem("Start", null, :start, {}));
            }
            menu.addItem(new MenuItem("Add manually", null, :addManually, {}));
            menu.addItem(new MenuItem("History", null, :history, {}));
            menu.addItem(new MenuItem("History(all)", null, :historyAll, {}));
            menu.addItem(new MenuItem("Settings", null, :settings, {}));
            menu.addItem(new MenuItem("How it works", null, :howItWorks, {}));
            menu.addItem(new MenuItem("About", null, :about, {}));
        } else if (screen == 2) {
            if (DiaperOptionsSetting.showTypes()) {
                _addDiaperTypeItems(menu);
            } else {
                menu.addItem(new MenuItem("Add diaper", null, :addDiaper, {}));
            }
            menu.addItem(new MenuItem("Undo last", null, :undoLast, {}));
            menu.addItem(new MenuItem("Add manually", null, :addManually, {}));
            menu.addItem(new MenuItem("History", null, :history, {}));
            menu.addItem(new MenuItem("History(all)", null, :historyAll, {}));
            menu.addItem(new MenuItem("Settings", null, :settings, {}));
            menu.addItem(new MenuItem("How it works", null, :howItWorks, {}));
            menu.addItem(new MenuItem("About", null, :about, {}));
        } else {
            if ((new SleepStore()).isOpen()) {
                menu.addItem(new MenuItem("End sleep", null, :endSleep, {}));
                menu.addItem(new MenuItem("End manually", null, :endSleepManual, {}));
            }
            menu.addItem(new MenuItem("Start sleep", null, :startSleep, {}));
            menu.addItem(new MenuItem("Start manually", null, :startSleepManual, {}));
            menu.addItem(new MenuItem("Undo last", null, :undoLast, {}));
            menu.addItem(new MenuItem("History", null, :history, {}));
            menu.addItem(new MenuItem("History(all)", null, :historyAll, {}));
            menu.addItem(new MenuItem("Settings", null, :settings, {}));
            menu.addItem(new MenuItem("How it works", null, :howItWorks, {}));
            menu.addItem(new MenuItem("About", null, :about, {}));
        }

        return menu;
    }

    static function buildStartMenu() {
        var menu = new WatchUi.Menu2({ :title => "Start" });
        _addFeedingItems(menu);
        return menu;
    }

    static function _addFeedingItems(menu) {
        var store = new AppSettingsStore();
        if (store.showFeedingSides()) {
            if (store.isFeedingEnabled(1)) {
                menu.addItem(new MenuItem("Left", null, :feedLeft, {}));
            }
            if (store.isFeedingEnabled(3)) {
                menu.addItem(new MenuItem("Bottle", null, :feedBottle, {}));
            }
            if (store.isFeedingEnabled(2)) {
                menu.addItem(new MenuItem("Right", null, :feedRight, {}));
            }
        } else {
            if (store.isFeedingEnabled(9)) {
                menu.addItem(new MenuItem("Breast", null, :feedBreast, {}));
            }
            if (store.isFeedingEnabled(3)) {
                menu.addItem(new MenuItem("Bottle", null, :feedBottle, {}));
            }
        }
        if (store.isFeedingEnabled(10)) {
            menu.addItem(new MenuItem("Food", null, :feedFood, {}));
        }
    }

    static function buildManualFeedingTypeMenu() {
        var menu = new WatchUi.Menu2({ :title => "Add manually" });
        var store = new AppSettingsStore();
        var count = 0;
        if (store.showFeedingSides()) {
            if (store.isFeedingEnabled(1)) {
                menu.addItem(new MenuItem("Left", null, :manualFeedLeft, {}));
                count += 1;
            }
            if (store.isFeedingEnabled(3)) {
                menu.addItem(new MenuItem("Bottle", null, :manualFeedBottle, {}));
                count += 1;
            }
            if (store.isFeedingEnabled(2)) {
                menu.addItem(new MenuItem("Right", null, :manualFeedRight, {}));
                count += 1;
            }
        } else {
            if (store.isFeedingEnabled(9)) {
                menu.addItem(new MenuItem("Breast", null, :manualFeedBreast, {}));
                count += 1;
            }
            if (store.isFeedingEnabled(3)) {
                menu.addItem(new MenuItem("Bottle", null, :manualFeedBottle, {}));
                count += 1;
            }
        }
        if (store.isFeedingEnabled(10)) {
            menu.addItem(new MenuItem("Food", null, :manualFeedFood, {}));
            count += 1;
        }
        if (count == 0) {
            menu.addItem(new MenuItem("No feed types on", null, :none, {}));
        }
        return menu;
    }

    static function buildManualDiaperTypeMenu() {
        var menu = new WatchUi.Menu2({ :title => "Add manually" });
        _addDiaperTypeItems(menu);
        return menu;
    }

    static function _addDiaperTypeItems(menu) {
        menu.addItem(new MenuItem("Pee", null, :diaperPee, {}));
        menu.addItem(new MenuItem("Poop", null, :diaperPoop, {}));
        menu.addItem(new MenuItem("Both", null, :diaperBoth, {}));
    }
}
