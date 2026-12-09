import Toybox.Lang;
import Toybox.Test;

// Koans, part 3: functions, control flow and method references.

//! Clamp a rep count into 0..99.
function clampReps(reps as Number) as Number {
    if (reps < 0) {
        return 0;
    }
    return reps > 99 ? 99 : reps;
}

(:test)
function koan16a_functions(logger as Logger) as Boolean {
    Test.assertEqual(clampReps(-3), 0);
    return true;
}

(:test)
function koan16b_functions(logger as Logger) as Boolean {
    Test.assertEqual(clampReps(12), 12);
    return true;
}

(:test)
function koan16c_functions(logger as Logger) as Boolean {
    Test.assertEqual(clampReps(150), 99);
    return true;
}

function liftName(lift as Symbol) as String {
    switch (lift) {
        case :squat:
            return "Squat";
        case :bench:
            return "Bench press";
        default:
            return "Unknown";
    }
}

(:test)
function koan17a_switch(logger as Logger) as Boolean {
    Test.assert(sameText(liftName(:bench), "Bench press"));
    return true;
}

(:test)
function koan17b_switch(logger as Logger) as Boolean {
    Test.assert(sameText(liftName(:curl), "Unknown"));
    return true;
}

function setsFor(goal as Symbol) as Number {
    var sets = 0;
    switch (goal) {
        case :strength:
            sets += 2;
            // No break: execution falls through into the next case, as in C.
        case :hypertrophy:
            sets += 3;
            break;
        default:
            sets = 1;
    }
    return sets;
}

(:test)
function koan18a_fallThrough(logger as Logger) as Boolean {
    Test.assertEqual(setsFor(:hypertrophy), 3);
    return true;
}

(:test)
function koan18b_fallThrough(logger as Logger) as Boolean {
    Test.assertEqual(setsFor(:strength), 5);
    return true;
}

(:test)
function koan18c_fallThrough(logger as Logger) as Boolean {
    Test.assertEqual(setsFor(:mobility), 1);
    return true;
}

class RepCounter {
    public var count as Number = 0;

    function bump() as Void {
        count += 1;
    }
}

(:test)
function koan19_methodReferences(logger as Logger) as Boolean {
    // Monkey C has no lambdas. A callback is a bound method: an object plus a function name.
    var counter = new RepCounter();
    var callback = counter.method(:bump);
    callback.invoke();
    callback.invoke();
    Test.assertEqual(counter.count, 2);
    return true;
}
