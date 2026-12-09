import Toybox.Lang;
import Toybox.Test;

// Koans, part 4: classes, inheritance, has, enums and statics.

class WorkoutSet {
    public var reps as Number;
    public var kg as Float;

    function initialize(reps as Number, kg as Float) {
        self.reps = reps;
        self.kg = kg;
    }

    function volume() as Float {
        return reps * kg;
    }
}

class BodyweightSet extends WorkoutSet {

    function initialize(reps as Number) {
        // Call the parent's initialize explicitly, by class name.
        WorkoutSet.initialize(reps, 0.0);
    }

    //! Override: for bodyweight work, count the reps as the volume.
    function volume() as Float {
        return reps.toFloat();
    }
}

(:test)
function koan20a_objects(logger as Logger) as Boolean {
    var squat = new WorkoutSet(5, 100.0);
    Test.assertEqual(squat.volume(), 500.0);
    return true;
}

(:test)
function koan20b_objects(logger as Logger) as Boolean {
    // == on objects compares identity, not contents.
    var a = new WorkoutSet(5, 80.0);
    var b = new WorkoutSet(5, 80.0);
    Test.assertEqual(a == b, false);
    return true;
}

(:test)
function koan20c_objects(logger as Logger) as Boolean {
    // == on objects compares identity, not contents.
    var a = new WorkoutSet(5, 80.0);
    Test.assertEqual(a == a, true);
    return true;
}

(:test)
function koan21a_inheritance(logger as Logger) as Boolean {
    var pullUps = new BodyweightSet(12);
    Test.assertEqual(pullUps.volume(), 12.0);
    return true;
}

(:test)
function koan21b_inheritance(logger as Logger) as Boolean {
    var pullUps = new BodyweightSet(12);
    Test.assertEqual(pullUps.kg, 0.0);
    return true;
}

(:test)
function koan21c_inheritance(logger as Logger) as Boolean {
    var pullUps = new BodyweightSet(12);
    Test.assertEqual(pullUps instanceof WorkoutSet, true);
    return true;
}

(:test)
function koan22a_has(logger as Logger) as Boolean {
    // "has" asks at runtime whether an object or module has a member with that name.
    // On real watches it's how you check for optional APIs.
    var squat = new WorkoutSet(5, 100.0);
    Test.assertEqual(squat has :volume, true);
    return true;
}

(:test)
function koan22b_has(logger as Logger) as Boolean {
    // "has" asks at runtime whether an object or module has a member with that name.
    // On real watches it's how you check for optional APIs.
    var squat = new WorkoutSet(5, 100.0);
    Test.assertEqual(squat has :rest, false);
    return true;
}

(:test)
function koan22c_has(logger as Logger) as Boolean {
    // "has" asks at runtime whether an object or module has a member with that name.
    // On real watches it's how you check for optional APIs: createBufferedBitmap()
    // only exists on watches with Connect IQ 4.0 or newer.
    Test.assertEqual(Toybox.Graphics has :createBufferedBitmap, true);
    return true;
}

enum Lift {
    LIFT_SQUAT,
    LIFT_BENCH,
    LIFT_DEADLIFT
}

class Plates {
    //! Static: called on the class, no instance needed.
    static function perSide(totalKg as Float, barKg as Float) as Float {
        return (totalKg - barKg) / 2;
    }
}

(:test)
function koan23a_enumsAndStatics(logger as Logger) as Boolean {
    // Enum members are Numbers, counting from 0 unless you assign values.
    Test.assertEqual(LIFT_DEADLIFT, 2);
    return true;
}

(:test)
function koan23b_enumsAndStatics(logger as Logger) as Boolean {
    // A static function is called on the class itself, with no object.
    Test.assertEqual(Plates.perSide(100.0, 20.0), 40.0);
    return true;
}
