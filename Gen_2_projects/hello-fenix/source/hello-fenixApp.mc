/*
This is the brains behind the application or watchface.
This file i responsible for cordinating and telling the watch what sensors to activate, where to store data and so on.
This is also why we have the functions for what happens when the application starts and when it stops
*/
import Toybox.Application;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class hello_fenixApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
        System.println("App.initalize");
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
        System.println("App.onStart");

    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
        System.println("App.onStop");

    }

    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {    
        System.println("App.getInitialView");
        var view = new hello_fenixView();
        return[view, new hello_fenixDelegate(view)];
    }

}

