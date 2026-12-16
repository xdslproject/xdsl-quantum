from collections.abc import Callable

from xdsl.ir import Dialect


def get_all_dialects() -> dict[str, Callable[[], Dialect]]:
    """Returns all available dialects."""

    def get_angle():
        from xdsl_quantum.dialects.angle import Angle

        return Angle

    def get_gate():
        from xdsl_quantum.dialects.gate import Gate

        return Gate

    def get_ket():
        from xdsl_quantum.dialects.ket import Ket

        return Ket

    def get_measure():
        from xdsl_quantum.dialects.measure import Measure

        return Measure

    def get_pauli():
        from xdsl_quantum.dialects.pauli import Pauli

        return Pauli

    def get_qir():
        from xdsl_quantum.dialects.qir import QIR

        return QIR

    def get_qref():
        from xdsl_quantum.dialects.qref import Qref

        return Qref

    def get_qssa():
        from xdsl_quantum.dialects.qssa import Qssa

        return Qssa

    def get_qu():
        from xdsl_quantum.dialects.qu import Qu

        return Qu

    def get_stim():
        from xdsl_quantum.dialects.stim import Stim

        return Stim

    return {
        "angle": get_angle,
        "gate": get_gate,
        "ket": get_ket,
        "measure": get_measure,
        "pauli": get_pauli,
        "qir": get_qir,
        "qref": get_qref,
        "qssa": get_qssa,
        "qu": get_qu,
        "stim": get_stim,
    }
