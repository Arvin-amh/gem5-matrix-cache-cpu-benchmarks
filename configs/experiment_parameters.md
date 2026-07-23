# پارامترهای پیکربندی gem5

تمام اجراها در حالت Syscall Emulation (SE) و با `SimpleMemory` انجام شده‌اند.

## ضرب ماتریس بدون cache

- CPU: `X86TimingSimpleCPU` (نسخه ISA-specific مدل `TimingSimpleCPU`)
- Memory: `SimpleMemory`, `512MiB`
- CPU clock: `2GHz`
- System clock: `1GHz`
- Cache hierarchy: غیرفعال

## ضرب ماتریس با cache

- CPU: `X86TimingSimpleCPU` (نسخه ISA-specific مدل `TimingSimpleCPU`)
- L1I: `32KiB`, 4-way
- L1D: `32KiB`, 4-way
- L2 unified: `256KiB`, 8-way
- Cache line: `64B`
- Memory: `SimpleMemory`, `512MiB`
- CPU clock: `2GHz`
- System clock: `1GHz`

## مقایسه CPU

- مدل‌ها: `X86AtomicSimpleCPU` و `X86O3CPU`، معادل‌های ISA-specific مدل‌های
  `AtomicSimpleCPU` و `DerivO3CPU`
- Memory: `SimpleMemory`, `512MiB`
- CPU clock: `2GHz`
- System clock: `1GHz`
- برنامه‌ها: نسخه recursive و نسخه iterative معکوس‌سازی لیست

اسکریپت مرجع استفاده‌شده `configs/deprecated/example/se.py` از همان نسخه gem5
است. آرگومان‌های دقیق هر اجرا در `scripts/run_all.sh` ثبت شده‌اند و فایل‌های
نهایی `config.ini` و `config.json` در پوشه هر نتیجه قرار دارند.
