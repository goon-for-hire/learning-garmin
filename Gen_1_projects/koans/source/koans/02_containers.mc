import Toybox.Lang;
import Toybox.Test;

// Koans, part 2: arrays, dictionaries and tuples.

(:test)
function koan10a_arrays(logger as Logger) as Boolean {
    // "as Array<Number>" makes a typed container: the checker rejects non-Numbers.
    var reps = [8, 8, 6] as Array<Number>;
    reps.add(5);
    Test.assertEqual(reps.size(), 4);
    return true;
}

(:test)
function koan10b_arrays(logger as Logger) as Boolean {
    // "as Array<Number>" makes a typed container: the checker rejects non-Numbers.
    var reps = [8, 8, 6] as Array<Number>;
    reps.add(5);
    Test.assertEqual(reps[3], 5);
    return true;
}

(:test)
function koan10c_arrays(logger as Logger) as Boolean {
    // "as Array<Number>" makes a typed container: the checker rejects non-Numbers.
    var reps = [8, 8, 6] as Array<Number>;
    reps.add(5);
    Test.assertEqual(reps.indexOf(6), 2);
    return true;
}

(:test)
function koan10d_arrays(logger as Logger) as Boolean {
    // "as Array<Number>" makes a typed container: the checker rejects non-Numbers.
    var reps = [8, 8, 6] as Array<Number>;
    reps.add(5);
    Test.assertEqual(reps.indexOf(12), -1);
    return true;
}

(:test)
function koan11_loops(logger as Logger) as Boolean {
    var reps = [8, 8, 6, 5] as Array<Number>;
    var total = 0;
    for (var i = 0; i < reps.size(); i++) {
        total += reps[i];
    }
    Test.assertEqual(total, 27);
    return true;
}

(:test)
function koan12_arraysAreReferences(logger as Logger) as Boolean {
    var a = [1, 2] as Array<Number>;
    var b = a;   // copies the reference, not the array
    b.add(3);
    Test.assertEqual(a.size(), 3);
    return true;
}

(:test)
function koan13a_slices(logger as Logger) as Boolean {
    // slice(start, end) copies [start, end): the end index is excluded.
    var weights = [10, 20, 30, 40] as Array<Number>;
    var middle = weights.slice(1, 3);
    Test.assertEqual(middle.size(), 2);
    return true;
}

(:test)
function koan13b_slices(logger as Logger) as Boolean {
    // slice(start, end) copies [start, end): the end index is excluded.
    var weights = [10, 20, 30, 40] as Array<Number>;
    var middle = weights.slice(1, 3);
    Test.assertEqual(middle[0], 20);
    return true;
}

(:test)
function koan14a_dictionaries(logger as Logger) as Boolean {
    var best = { "squat" => 120, "bench" => 85 } as Dictionary<String, Number>;
    best["deadlift"] = 160;
    Test.assertEqual(best.size(), 3);
    return true;
}

(:test)
function koan14b_dictionaries(logger as Logger) as Boolean {
    var best = { "squat" => 120, "bench" => 85 } as Dictionary<String, Number>;
    best["deadlift"] = 160;
    Test.assertEqual(best.hasKey("bench"), true);
    return true;
}

(:test)
function koan14c_dictionaries(logger as Logger) as Boolean {
    var best = { "squat" => 120, "bench" => 85 } as Dictionary<String, Number>;
    best["deadlift"] = 160;
    // A missing key gives null, not an error.
    assertEqualOrNull(best["row"], null);
    return true;
}

(:test)
function koan14d_dictionaries(logger as Logger) as Boolean {
    var best = { "squat" => 120, "bench" => 85 } as Dictionary<String, Number>;
    best["deadlift"] = 160;
    best.remove("squat");
    Test.assertEqual(best.size(), 2);
    return true;
}

(:test)
function koan14e_dictionaries(logger as Logger) as Boolean {
    // Symbols make cheap, typo-proof keys. The API uses them for options.
    var options = { :reps => 5, :kg => 80.0 };
    assertEqualOrNull(options[:reps], 5);
    return true;
}

(:test)
function koan15a_tuples(logger as Logger) as Boolean {
    // A tuple (System 7+) has a fixed length and a type per position.
    var set = [5, "squat"] as [Number, String];
    Test.assertEqual(set[0], 5);
    return true;
}

(:test)
function koan15b_tuples(logger as Logger) as Boolean {
    // A tuple (System 7+) has a fixed length and a type per position.
    var set = [5, "squat"] as [Number, String];
    Test.assert(sameText(set[1], "squat"));
    return true;
}
