from xdsl.ir import Dialect
from xdsl.irdl import irdl_attr_definition

from xdsl_quantum.core.arity import SingleQubit
from xdsl_quantum.core.state import StateAttribute


@irdl_attr_definition
class ZeroAttribute(StateAttribute, SingleQubit):
    """
    State attribute for |0>
    """

    name = "ket.zero"


@irdl_attr_definition
class OneAttribute(StateAttribute, SingleQubit):
    """
    State attribute for |1>
    """

    name = "ket.one"


@irdl_attr_definition
class PlusAttribute(StateAttribute, SingleQubit):
    """
    State attribute for |+> = 1/√2(|0> + |1>)
    """

    name = "ket.plus"


@irdl_attr_definition
class MinusAttribute(StateAttribute, SingleQubit):
    """
    State attribute for |-> = 1/√2(|0> - |1>)
    """

    name = "ket.minus"


@irdl_attr_definition
class LeftAttribute(StateAttribute, SingleQubit):
    """
    State attribute for |L> = 1/√2(|0> + i|1>)
    Sometimes known as |i>
    """

    name = "ket.left"


@irdl_attr_definition
class RightAttribute(StateAttribute, SingleQubit):
    """
    State attribute for |R> = 1/√2(|0> - i|1>)
    Sometimes known as |-i>
    """

    name = "ket.right"


Ket = Dialect(
    "ket",
    [],
    [
        ZeroAttribute,
        OneAttribute,
        PlusAttribute,
        MinusAttribute,
        LeftAttribute,
        RightAttribute,
    ],
)
