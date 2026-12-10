import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Lang;
import Toybox.WatchUi;
import Toybox.System;

/*
This file is used for rendering all of the animations and drawing on the screen.
simple functions for animation updates etc gets put in this file but functions for what the buttons do is not supposed to be put here but in the hello-fenixApp file
The function for the update animation goes here but it get's called from the app file I (belive)
*/
class hello_fenixView extends WatchUi.View {

    private var _presses as Number=0;


    function initialize() {
        View.initialize();
        System.println("View.initalize");
    }

    // Load your resources here
    function onLayout(dc as Dc) as Void {
        System.println("View.onLayout " + dc.getWidth() + "x" + dc.getHeight());
        setLayout(Rez.Layouts.MainLayout(dc));
    }

    // Called when this View is brought to the foreground. Restore
    // the state of this View and prepare it to be shown. This includes
    // loading resources into memory.
    function onShow() as Void {
        System.println("View.onShow");
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {
        var count = View.findDrawableById("CountLabel") as Text;
        count.setText(_presses.toString());
        // Call the parent onUpdate function to redraw the layout
        View.onUpdate(dc);
    }

    function increment() as Void{
        System.println("View.increment");
        _presses += 1;
        WatchUi.requestUpdate();
    }

}
