import Toybox.Lang;
import Toybox.Test;

//! The blank you replace in every koan. It's a String on purpose:
//! it can never accidentally equal a number, a boolean or null.
const FILL_ME_IN = "<fill me in>";

//! True when actual holds exactly the characters in expected.
//! Compare String contents with equals(): == on Strings compares identity, as in Java.
function sameText(actual as String or Null, expected as String) as Boolean {
    if (actual != null) {
        return actual.equals(expected);
    }
    return false;
}

//! Test.assertEqual() for values that can be null. The SDK declares the first
//! parameter of assertEqual() as Object, which doesn't include null, so strict
//! type checking refuses calls like assertEqual("x".toNumber(), null).
//! The second parameter does accept null, so a non-null actual goes straight on.
function assertEqualOrNull(actual as Object or Null, expected as Object or Null) as Void {
    if (actual != null) {
        Test.assertEqual(actual, expected);
    } else {
        Test.assertMessage(expected == null, Lang.format("expected $1$, got null", [expected]));
    }
}
