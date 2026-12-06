// RUN: XDSL_ROUNDTRIP
// RUN: XDSL_GENERIC_ROUNDTRIP

// CHECK: "test.op"() : () -> (!qu.ref, !qu.ref)
// CHECK-GENERIC: "test.op"() : () -> (!qu.ref, !qu.ref)
%q0, %q1 = "test.op"() : () -> (!qu.ref, !qu.ref)

// CHECK-NEXT: qref.gate<#pauli.x> %q0
// CHECK-GENERIC-NEXT: "qref.gate"(%q0) <{gate = #pauli.x, operandSegmentSizes = array<i32: 0, 1>}> : (!qu.ref) -> ()
qref.gate<#pauli.x> %q0

// CHECK-NEXT: qref.gate<#gate.id> %q0
// CHECK-GENERIC-NEXT: "qref.gate"(%q0) <{gate = #gate.id, operandSegmentSizes = array<i32: 0, 1>}> : (!qu.ref) -> ()
qref.gate<#gate.id> %q0

// CHECK-NEXT: qref.gate<#gate.id> %q0, %q1
// CHECK-GENERIC-NEXT: "qref.gate"(%q0, %q1) <{gate = #gate.id, operandSegmentSizes = array<i32: 0, 2>}> : (!qu.ref, !qu.ref) -> ()
qref.gate<#gate.id> %q0, %q1

// CHECK-NEXT: qref.gate<#gate.control<#pauli.x>> %q0, %q1
// CHECK-GENERIC-NEXT: qref.gate"(%q0, %q1) <{gate = #gate.control<#pauli.x>, operandSegmentSizes = array<i32: 0, 2>}> : (!qu.ref, !qu.ref) -> ()
qref.gate<#gate.control<#pauli.x>> %q0, %q1

// CHECK-NEXT: %angle = "test.op"() : () -> !angle.type
%angle = "test.op"() : () -> !angle.type

// CHECK-NEXT: qref.gate<#gate.rx>[%angle] %q0
// CHECK-GENERIC: "qref.gate"(%angle, %q0) <{gate = #gate.rx, operandSegmentSizes = array<i32: 1, 1>}> : (!angle.type, !qu.ref) -> ()
qref.gate<#gate.rx>[%angle] %q0

// CHECK-NEXT: qref.gate<#gate.ry>[%angle] %q0
// CHECK-GENERIC-NEXT: "qref.gate"(%angle, %q0) <{gate = #gate.ry, operandSegmentSizes = array<i32: 1, 1>}> : (!angle.type, !qu.ref) -> ()
qref.gate<#gate.ry>[%angle] %q0

// CHECK-NEXT: qref.gate<#gate.rz>[%angle] %q0
// CHECK-GENERIC-NEXT: "qref.gate"(%angle, %q0) <{gate = #gate.rz, operandSegmentSizes = array<i32: 1, 1>}> : (!angle.type, !qu.ref) -> ()
qref.gate<#gate.rz>[%angle] %q0

// CHECK-NEXT: %m0 = qref.measure<#measure.x> %q0
// CHECK-GENERIC-NEXT: %m0 = "qref.measure"(%q0) <{gate = #measure.x, operandSegmentSizes = array<i32: 0, 1>}> : (!qu.ref) -> i1
%m0 = qref.measure<#measure.x> %q0

// CHECK-NEXT: %m1 = qref.measure<#measure.y> %q1
// CHECK-GENERIC-NEXT: %m1 = "qref.measure"(%q1) <{gate = #measure.y, operandSegmentSizes = array<i32: 0, 1>}> : (!qu.ref) -> i1
%m1 = qref.measure<#measure.y> %q1

// CHECK-NEXT: %m2 = qref.measure<#measure.z> %q1
// CHECK-GENERIC-NEXT: %m2 = "qref.measure"(%q1) <{gate = #measure.z, operandSegmentSizes = array<i32: 0, 1>}> : (!qu.ref) -> i1
%m2 = qref.measure<#measure.z> %q1

// CHECK-NEXT: %m3 = qref.measure<#measure.z> %q1
// CHECK-GENERIC-NEXT: %m3 = "qref.measure"(%q1) <{gate = #measure.z, operandSegmentSizes = array<i32: 0, 1>}> : (!qu.ref) -> i1
%m3 = qref.measure<#measure.z> %q1
