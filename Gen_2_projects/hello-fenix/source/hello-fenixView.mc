import Toybox.Graphics;
import Toybox.WatchUi;

/*
This file is used for rendering all of the animations and drawing on the screen.
simple functions for animation updates etc gets put in this file but functions for what the buttons do is not supposed to be put here but in the hello-fenixApp file
The function for the update animation goes here but it get's called from the app file I (belive)
*/
class hello_fenixView extends WatchUi.View {

    function initialize() {
        View.initialize();
    }

    // Load your resources here
    function onLayout(dc as Dc) as Void {
        setLayout(Rez.Layouts.MainLayout(dc));
    }

    // Called when this View is brought to the foreground. Restore
    // the state of this View and prepare it to be shown. This includes
    // loading resources into memory.
    function onShow() as Void {
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {
        // Call the parent onUpdate function to redraw the layout
        View.onUpdate(dc);
    }

    // Called when this View is removed from the screen. Save the
    // state of this View here. This includes freeing resources from
    // memory.
    function onHide() as Void {
    }

}
