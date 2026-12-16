"""Check the compiler and run compiled Cortex-M7 instructions on a virtual CPU."""
import subprocess, sys, tempfile
from pathlib import Path
from elftools.elf.elffile import ELFFile
from capstone import Cs, CS_ARCH_ARM, CS_MODE_THUMB
from unicorn import Uc, UC_ARCH_ARM, UC_MODE_THUMB, UC_MODE_MCLASS
from unicorn.arm_const import UC_ARM_REG_R0, UC_ARM_REG_LR, UC_CPU_ARM_CORTEX_M7

with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp)
    (path/'test.c').write_text('unsigned plus(unsigned x){return x+12;}')
    subprocess.run([sys.executable,'-m','ziglang','cc','-target','thumb-freestanding-eabi',
        '-mcpu=cortex_m7','-Oz','-ffreestanding','-c','test.c','-o','test.o'],check=True,cwd=path)
    with (path/'test.o').open('rb') as f:
        elf=ELFFile(f)
        code=next(s.data() for s in elf.iter_sections() if s.name.startswith('.text') and s.data())
    emu=Uc(UC_ARCH_ARM,UC_MODE_THUMB|UC_MODE_MCLASS)
    emu.ctl_set_cpu_model(UC_CPU_ARM_CORTEX_M7)
    emu.mem_map(0x1000,4096)
    emu.mem_write(0x1000,code)
    emu.reg_write(UC_ARM_REG_R0,60)
    emu.reg_write(UC_ARM_REG_LR,0x1801)
    emu.emu_start(0x1001,0x1800,count=30)
    assert emu.reg_read(UC_ARM_REG_R0)==72
    for i in Cs(CS_ARCH_ARM,CS_MODE_THUMB).disasm(code,0x1000):
        print(i.mnemonic,i.op_str)
    print('Cortex-M7 OK, 60 + 12 = 72')
