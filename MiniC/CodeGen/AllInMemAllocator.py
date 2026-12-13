from Lib import RiscV
from Lib.Operands import Temporary, Operand, S
from Lib.Statement import Instruction
from Lib.Allocator import Allocator
from typing import List


class AllInMemAllocator(Allocator):

    def replace(self, old_instr: Instruction) -> List[Instruction]:
        """Replace Temporary operands with the corresponding allocated
        memory location."""
        numreg = 1
        before: List[Instruction] = []
        after: List[Instruction] = []
        new_args: List[Operand] = []
        for i, arg in enumerate(old_instr.args()):
            if not isinstance(arg, Temporary):
                new_args.append(arg)
            elif i == 0 and not old_instr.is_read_only():
                new_args.append(S[3])
                after.append(RiscV.sd(S[3], arg.get_alloced_loc()))
            else:
                reg = S[numreg]
                numreg += 1
                before.append(RiscV.ld(reg, arg.get_alloced_loc()))
                new_args.append(reg)
        new_instr = old_instr.with_args(new_args)
        return before + [new_instr] + after

    def prepare(self) -> None:
        """Allocate all temporaries to memory.
        Invariants:
        - Expanded instructions can use s2 and s3
          (to store the values of temporaries before the actual instruction).
        """
        self._fdata._pool.set_temp_allocation(
            {temp: self._fdata.fresh_offset()
             for temp in self._fdata._pool.get_all_temps()})
