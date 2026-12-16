// RUN: XDSL_ROUNDTRIP

// Test state attributes
"test.op"() {
  // CHECK: zero = #ket.zero
  zero = #ket.zero,
  // CHECK-SAME: one = #ket.one
  one = #ket.one,
  // CHECK-SAME: plus = #ket.plus
  plus = #ket.plus,
  // CHECK-SAME: minus = #ket.minus
  minus = #ket.minus,
  // CHECK-SAME: left = #ket.left
  left = #ket.left,
  // CHECK-SAME: right = #ket.right
  right = #ket.right
} : () -> ()
