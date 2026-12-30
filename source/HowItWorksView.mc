import Toybox.Graphics;
import Toybox.System;
import Toybox.WatchUi;

class HowItWorksView extends WatchUi.View {

    var _scrollY;
    var _scrollLineStep;

    function initialize() {
        View.initialize();
        _scrollY = 0;
        _scrollLineStep = 24;
    }

    function onShow() {
        // Always start at top when entering this screen.
        _scrollY = 0;
    }

    function _lines() {
        if (!System.getDeviceSettings().isTouchScreen) {
            return [
                "UP / DOWN:",
                "Switch screens",
                "",
                "SELECT opens menu",
                "Choose a feeding type",
                "or log a diaper",
                "Settings: feed types",
                "and diaper options",
                "",
                "For an earlier time:",
                "Choose Add manually",
                "UP / DOWN sets time",
                "SELECT steps / saves",
                "BACK cancels",
                "",
                "Sleep menu: start or",
                "end the latest sleep",
                "Manual time is today",
                "",
                "Undo last removes",
                "latest entry here",
                "",
                "See History for logs"
            ];
        }
        return [
            "Track feeding and",
            "diaper events",
            "",
            "Feeding screen:",
            "L = left side feeding",
            "R = right side feeding",
            "B = bottle feeding",
            "Settings can enable:",
            "Breast or Food",
            "",
            "Blinking minutes:",
            "timer only, not saved",
            "",
            "Diaper screen:",
            "Tap to log a change",
            "Enable Pee / Poop / Both",
            "in Diaper options",
            "",
            "Sleep screen:",
            "Tap top for sleep menu",
            "Start or end sleep",
            "Manual time is today",
            "",
            "Add manually:",
            "Menu Add manually",
            "or hold a feeding button",
            "Choose time from today",
            "",
            "Each tap saves a start time",
            "Sleep can have an end",
            "",
            "Menu Undo last removes",
            "latest entry here",
            "",
            "Settings:",
            "choose which screen",
            "opens first"
        ];
    }

    function onUpdate(dc) {
        var w = dc.getWidth();
        var h = dc.getHeight();

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.fillRectangle(0, 0, w, h);

        var titleY = h * 10 / 100;
        if (titleY < 16) {
            titleY = 16;
        }

        var compact = System.getDeviceSettings().screenShape == System.SCREEN_SHAPE_SEMI_OCTAGON;
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.drawText(
            compact ? w * 32 / 100 : w / 2,
            titleY,
            Graphics.FONT_TINY,
            "How it works",
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER
        );

        var font = Graphics.FONT_XTINY;
        var lineH = dc.getFontHeight(font) + 4;
        _scrollLineStep = lineH;
        var startY = h * (compact ? 40 : 24) / 100;
        var x = w * 12 / 100;
        if (x < 12) {
            x = 12;
        }
        var wrappedLines = _lines();
        var clipTop = startY - lineH / 2;
        if (clipTop < 0) {
            clipTop = 0;
        }
        var clipH = h - clipTop;
        if (clipH < lineH) {
            clipH = lineH;
        }
        var totalContentH = wrappedLines.size() * lineH;
        var viewportH = h - startY;
        // Extra slack so the last lines can scroll above the round bezel / bottom safe area.
        var bottomScrollSlack = lineH * 2 + h * 10 / 100;
        var maxScroll = totalContentH - viewportH + bottomScrollSlack;
        if (maxScroll < 0) {
            maxScroll = 0;
        }
        if (_scrollY < 0) {
            _scrollY = 0;
        }
        if (_scrollY > maxScroll) {
            _scrollY = maxScroll;
        }

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.setClip(0, clipTop, w, clipH);
        for (var i = 0; i < wrappedLines.size(); i += 1) {
            var text = wrappedLines[i];
            if (text.length() > 0) {
                dc.drawText(
                    x,
                    startY + i * lineH - _scrollY,
                    font,
                    text,
                    Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER
                );
            }
        }
        dc.clearClip();
    }
}
