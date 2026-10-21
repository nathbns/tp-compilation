# Visitor to *typecheck* MiniC files
from enum import Enum
from typing import List, NoReturn

from Lib.Errors import MiniCTypeError
from MiniCParser import MiniCParser
from MiniCVisitor import MiniCVisitor


class BaseType(Enum):
    Float, Integer, Boolean, String = range(4)


# Basic Type Checking for MiniC programs.
class MiniCTypingVisitor(MiniCVisitor):
    def __init__(self):
        self._memorytypes = dict()  # id -> types
        # For now, we don't have real functions ...
        self._current_function = "main"

    def _raise(self, ctx, for_what, *types):
        raise MiniCTypeError(
            f"In function {self._current_function}:"
            f" Line {ctx.start.line} col {ctx.start.column}:"
            f" invalid type for {for_what}:"
            f" {' and '.join(t.name.lower() for t in types)}"
        )

    def _assertSameType(self, ctx, for_what, *types):
        if not all(types[0] == t for t in types):
            raise MiniCTypeError(
                f"In function {self._current_function}:"
                f" Line {ctx.start.line}"
                f" col {ctx.start.column}:"
                f" type mismatch for {for_what}:"
                f" {' and '.join(t.name.lower() for t in types)}"
            )

    def _raiseNonType(self, ctx, message) -> NoReturn:
        raise MiniCTypeError(
            f"In function {self._current_function}:"
            f" Line {ctx.start.line}"
            f" col {ctx.start.column}: {message}"
        )

    # type declaration

    def visitVarDecl(self, ctx) -> None:
        var_type = self.visit(ctx.typee())
        for name in self.visit(ctx.id_l()):
            if name in self._memorytypes:
                self._raiseNonType(ctx, f"Variable {name} already declared")
            self._memorytypes[name] = var_type

    def visitBasicType(self, ctx):
        assert ctx.mytype is not None
        if ctx.mytype.type == MiniCParser.INTTYPE:
            return BaseType.Integer
        elif ctx.mytype.type == MiniCParser.FLOATTYPE:
            return BaseType.Float
        elif ctx.mytype.type == MiniCParser.BOOLTYPE:
            return BaseType.Boolean
        elif ctx.mytype.type == MiniCParser.STRINGTYPE:
            return BaseType.String
        else:
            raise MiniCInternalError(f"Unknow type {ctx.getText()}")

    def visitIdList(self, ctx) -> List[str]:
        return [ctx.ID().getText()] + self.visit(ctx.id_l())

    def visitIdListBase(self, ctx) -> List[str]:
        return [ctx.ID().getText()]

    # typing visitors for expressions, statements !

    # visitors for atoms --> type
    def visitParExpr(self, ctx):
        return self.visit(ctx.expr())

    def visitIntAtom(self, ctx):
        return BaseType.Integer

    def visitFloatAtom(self, ctx):
        return BaseType.Float

    def visitBooleanAtom(self, ctx):
        return BaseType.Boolean

    def visitIdAtom(self, ctx):
        try:
            return self._memorytypes[ctx.getText()]
        except KeyError:
            self._raiseNonType(ctx, f"Undefined variable {ctx.getText()}")

    def visitStringAtom(self, ctx):
        return BaseType.String

    # now visit expr

    def visitAtomExpr(self, ctx):
        return self.visit(ctx.atom())

    def visitOrExpr(self, ctx):
        ltype = self.visit(ctx.expr(0))
        rtype = self.visit(ctx.expr(1))
        if ltype != BaseType.Boolean or rtype != BaseType.Boolean:
            self._raise(ctx, "Boolean operands", ltype, rtype)
        return BaseType.Boolean

    def visitAndExpr(self, ctx):
        ltype = self.visit(ctx.expr(0))
        rtype = self.visit(ctx.expr(1))
        if ltype != BaseType.Boolean or rtype != BaseType.Boolean:
            self._raise(ctx, "Boolean operands", ltype, rtype)
        return BaseType.Boolean

    def visitEqualityExpr(self, ctx):
        assert ctx.myop is not None
        ltype = self.visit(ctx.expr(0))
        rtype = self.visit(ctx.expr(1))
        self._assertSameType(ctx, "equality operands", ltype, rtype)
        return BaseType.Boolean

    def visitRelationalExpr(self, ctx):
        assert ctx.myop is not None
        ltype = self.visit(ctx.expr(0))
        rtype = self.visit(ctx.expr(1))
        # self._assertSameType(ctx, "comparison operands", ltype, rtype)
        if ltype != rtype or ltype not in (BaseType.Integer, BaseType.Float):
            self._raise(ctx, "comparison operands", ltype, rtype)
        return BaseType.Boolean

    def visitAdditiveExpr(self, ctx):
        assert ctx.myop is not None
        ltype = self.visit(ctx.expr(0))
        rtype = self.visit(ctx.expr(1))
        # self._assertSameType(ctx, "addition operands", ltype, rtype)
        if ctx.myop.type == MiniCParser.PLUS:
            ok = (BaseType.Integer, BaseType.Float, BaseType.String)
        else:
            ok = (BaseType.Integer, BaseType.Float)

        if ltype != rtype or ltype not in ok:
            self._raise(ctx, "additive operands", ltype, rtype)
        return ltype

    def visitMultiplicativeExpr(self, ctx):
        assert ctx.myop is not None
        ltype = self.visit(ctx.expr(0))
        rtype = self.visit(ctx.expr(1))
        # self._assertSameType(ctx, "addition operands", ltype, rtype)
        if ctx.myop.type == MiniCParser.MOD:
            ok = (BaseType.Integer,)
        else:
            ok = (BaseType.Integer, BaseType.Float)

        if ltype != rtype or ltype not in ok:
            self._raise(ctx, "multiplicative operands", ltype, rtype)
        return ltype

    def visitNotExpr(self, ctx):
        etype = self.visit(ctx.expr())
        if etype != BaseType.Boolean:
            self._raise(ctx, "not expression", etype)
        return BaseType.Boolean

    def visitUnaryMinusExpr(self, ctx):
        etype = self.visit(ctx.expr())
        if etype not in (BaseType.Integer, BaseType.Float):
            self._raise(ctx, "unary minus operands", etype)
        return etype

    # visit statements

    def visitPrintlnintStat(self, ctx):
        etype = self.visit(ctx.expr())
        if etype != BaseType.Integer:
            self._raise(ctx, "println_int statement", etype)

    def visitPrintlnfloatStat(self, ctx):
        etype = self.visit(ctx.expr())
        if etype != BaseType.Float:
            self._raise(ctx, "println_float statement", etype)

    def visitPrintlnboolStat(self, ctx):
        etype = self.visit(ctx.expr())
        if etype != BaseType.Boolean:
            self._raise(ctx, "println_bool statement", etype)

    def visitPrintlnstringStat(self, ctx):
        etype = self.visit(ctx.expr())
        if etype != BaseType.String:
            self._raise(ctx, "println_string statement", etype)

    def visitAssignStat(self, ctx):
        name = ctx.ID().getText()
        if name not in self._memorytypes:
            self._raiseNonType(ctx, f"Undefined variable {name}")
        etype = self.visit(ctx.expr())
        self._assertSameType(ctx, name, self._memorytypes[name], etype)

    def visitWhileStat(self, ctx):
        ctype = self.visit(ctx.expr())
        if ctype != BaseType.Boolean:
            self._raise(ctx, "while condition", ctype)
        self.visit(ctx.body)

    def visitIfStat(self, ctx):
        ctype = self.visit(ctx.expr())
        if ctype != BaseType.Boolean:
            self._raise(ctx, "if condition", ctype)
        self.visit(ctx.then_block)
        if ctx.else_block is not None:
            self.visit(ctx.else_block)
