from enum import Enum, auto


class Command(Enum):
    PUSH = auto()
    POP = auto()
    LABEL = auto()
    GOTO = auto()
    IF = auto()
    FUNCTION = auto()
    RETURN = auto()
    CALL = auto()
    ARITHMETIC = auto()
    NONE = auto()
