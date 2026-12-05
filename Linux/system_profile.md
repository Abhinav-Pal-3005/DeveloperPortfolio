# System Profile — Abhinav Pal

**Workstation:** MacBook Air (Apple M4)  
**Operating system:** macOS 27.0 (Darwin kernel)  
**Profile captured:** 4 December 2026

> **Environment note:** This workstation runs macOS, which is Unix-based. The
> Linux utilities `lscpu`, `free -h`, and `lsblk` are not shipped with macOS, so
> their native macOS equivalents (`system_profiler`, `sysctl`, `vm_stat`,
> `diskutil`, and `sw_vers`) were used to collect the same information. The
> commands are listed below the table.

## Hardware and System Specifications

| Component | Specification |
|-----------|---------------|
| CPU model | Apple M4 (10 cores: 4 performance + 6 efficiency) |
| CPU architecture | ARM64 (Apple Silicon) |
| Total RAM | 16 GB (17,179,869,184 bytes) |
| Available RAM | Approximately 5.9 GB at capture time |
| Primary storage | 245.1 GB SSD (APFS, `Macintosh HD`) |
| Operating system | macOS 27.0 |
| Kernel version | Darwin 27.0.0 (`xnu-13432.1.9~1/RELEASE_ARM64_T8132`) |
| Device model | MacBook Air `Mac16,12` |
| Hostname | `abhinavpal` |

### Commands used

```bash
system_profiler SPHardwareDataType
sysctl -n machdep.cpu.brand_string
sysctl -n hw.ncpu
sysctl -n hw.memsize
vm_stat
diskutil info /
sw_vers
uname -a
```

Linux equivalents: `lscpu`, `free -h`, `lsblk`, `uname -a`.

---

## Binary Number Representation

### 1. Decimal 75 → Binary (repeated division by 2)

| Division | Quotient | Remainder |
|----------|----------|-----------|
| 75 ÷ 2 | 37 | **1** |
| 37 ÷ 2 | 18 | **1** |
| 18 ÷ 2 | 9 | **0** |
| 9 ÷ 2 | 4 | **1** |
| 4 ÷ 2 | 2 | **0** |
| 2 ÷ 2 | 1 | **0** |
| 1 ÷ 2 | 0 | **1** |

Reading the remainders from the bottom to the top:

```text
75₁₀ = 1001011₂
```

Verification: `64 + 8 + 2 + 1 = 75`.

### 2. Binary 110101 → Decimal (positional weight method)

| Bit | Position | Weight | Calculation |
|-----|----------|--------|-------------|
| 1 | 5 | 2⁵ = 32 | 1 × 32 = 32 |
| 1 | 4 | 2⁴ = 16 | 1 × 16 = 16 |
| 0 | 3 | 2³ = 8 | 0 × 8 = 0 |
| 1 | 2 | 2² = 4 | 1 × 4 = 4 |
| 0 | 1 | 2¹ = 2 | 0 × 2 = 0 |
| 1 | 0 | 2⁰ = 1 | 1 × 1 = 1 |

```text
110101₂ = 32 + 16 + 0 + 4 + 0 + 1 = 53₁₀
```

### 3. Why computers use binary internally

Computers use binary because their electronic circuits have two stable states
(on/off, high/low voltage), and representing data with only 0 and 1 makes
storage, switching, and error-resistant logic simple and reliable.
