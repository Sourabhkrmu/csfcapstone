# Linux System Profile

**Environment:** Ubuntu 24.04.5 LTS cloud virtual machine (Killercoda)

| Component | Specification |
|---|---|
| Operating System | Ubuntu 24.04.5 LTS |
| Kernel | Linux 6.8.0-147-generic |
| Architecture | x86_64 |
| CPU | Intel Xeon E312xx (Sandy Bridge) |
| Virtual CPU cores | 1 |
| Total RAM | 1.9 GiB |
| Available RAM | 1.4 GiB |
| Root storage | 19 GiB (`/dev/vda1`) |
| Virtualization | KVM |

**Storage note:** The reported virtual disk ROTA value is 1. This does not independently prove whether the physical host uses an HDD or SSD.

## Binary Number Representation

### Decimal 75 to Binary

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading remainders from bottom to top: **(75)₁₀ = (1001011)₂**

### Binary 110101 to Decimal

`1×2⁵ + 1×2⁴ + 0×2³ + 1×2² + 0×2¹ + 1×2⁰`

`= 32 + 16 + 0 + 4 + 0 + 1 = 53`

**Answer:** (110101)₂ = (53)₁₀

Computers use binary because digital electronic circuits represent information using two states, commonly represented as 0 and 1.
