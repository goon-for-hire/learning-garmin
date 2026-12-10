import Toybox.Lang;
import Toybox.WatchUi;
import Toybox.System;
/*
As the name suggests this file handles inputs from the watch such as button presses and screen interactions.
Here you add the functions that should be called for the different buttons.
*/
class hello_fenixDelegate extends WatchUi.BehaviorDelegate {

    private var _view as hello_fenixView;

    function initialize(view as hello_fenixView) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    function onSelect() as Boolean {
        System.println("Delegate.onSelect");
        _view.increment();
        return true;
    }


}