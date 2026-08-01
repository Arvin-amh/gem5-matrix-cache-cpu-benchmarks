# راهنمای گرفتن اسکرین‌شات واقعی روی macOS

همه دستورها را در برنامه Terminal و از مسیر پروژه اجرا کنید:

```bash
cd /Users/arvin/Documents/ACA_Proj3/ACA_Project3_Submission
```

## آماده‌سازی یک‌باره

Docker Desktop را باز کنید و صبر کنید تا وضعیت آن Running شود. سپس:

```bash
brew install zig
chmod +x scripts/*.sh scripts/*.py
./scripts/compile.sh
./scripts/run_all_macos.sh
python3 scripts/summarize_stats.py
```

## تصاویر لازم

پیش از هر تصویر `clear` بزنید و پنجره Terminal را تقریباً 120 ستون در 35
سطر تنظیم کنید. هر فرمان زیر یک تصویر مستقل می‌سازد.

### 01_compile_user.png

```bash
clear
./scripts/compile.sh
```

قسمت انتهایی شامل چهار خط `ELF 64-bit`, `x86-64` و `statically linked`
در تصویر دیده شود.

### 02_matrix_no_cache_user.png

```bash
clear
grep -E '^(=====|Command:|algorithm=|Exiting @ tick)' \
  logs/matrix_naive_no_cache.log logs/matrix_tiled_no_cache.log
```

### 03_matrix_cache_user.png

```bash
clear
grep -E '^(=====|Command:|algorithm=|Exiting @ tick)' \
  logs/matrix_naive_cache.log logs/matrix_tiled_cache.log
```

### 04_matrix_stats_user.png

```bash
clear
sed -n '1,6p' results/summary.md
```

### 05_cpu_models_user.png

```bash
clear
grep -E '^(=====|Command:|Exiting @ tick)' \
  logs/list_recursive_atomic.log logs/list_recursive_o3.log \
  logs/list_iterative_atomic.log logs/list_iterative_o3.log
```

### 06_cpu_stats_user.png

```bash
clear
sed -n '1,2p;7,10p' results/summary.md
```

### 07_config_user.png

```bash
clear
python3 scripts/show_config_summary.py
```

## روش ذخیره تصویر

برای انتخاب دقیق ناحیه Terminal کلیدهای `Shift + Command + 4` را بزنید،
کادر خروجی را بکشید و رها کنید. تصویر معمولاً روی Desktop ذخیره می‌شود.
هر هفت PNG را با نام‌های بالا در همین گفتگو آپلود کنید. نوار عنوان Terminal،
فرمان اجراشده و کل خروجی مرتبط در تصویر باقی بماند و هیچ خطی ویرایش نشود.
