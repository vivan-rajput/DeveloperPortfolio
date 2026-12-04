# Linux workstation profile

Captured on 4 December 2026 in an Alpine Linux guest running under v86 on a MacBook Air. Measurements describe what Linux can see inside the guest. The host uses an Apple M5 with 10 cores and 16 GB of physical memory.

| Component | Specification |
| --- | --- |
| CPU model | Emulated Intel Pentium III (Katmai), i686 |
| CPU cores | 1 socket × 1 core × 1 thread |
| Memory | 216 MiB total usable memory and 172 MiB available at capture; 256 MiB assigned to the guest |
| Primary block device | /dev/sda, 64 MiB virtual ATA disk. Linux reports ROTA=1 (rotational/HDD). The guest boots from a RAM-backed filesystem. |
| Operating system | Alpine Linux 3.22.8 |
| Kernel | 6.12.120-0-virt |

The [hardware transcript](hardware_output.txt) contains the output of `lscpu`, `free -h`, `lsblk -o NAME,SIZE,TYPE,ROTA,MODEL`, `uname -a` and `cat /etc/os-release`, in that order. The [command transcript](commands_output.txt) records the home directory, running processes, mounted filesystems and memory usage. Memory and process values can change between runs.

## Binary Number Representation

### Convert 75 to binary

Divide by two until the quotient reaches zero. Each remainder supplies one bit, starting at the rightmost bit.

| Dividend | Quotient | Remainder |
| ---: | ---: | ---: |
| 75 | 37 | 1 |
| 37 | 18 | 1 |
| 18 | 9 | 0 |
| 9 | 4 | 1 |
| 4 | 2 | 0 |
| 2 | 1 | 0 |
| 1 | 0 | 1 |

Reading the remainders from bottom to top gives **1001011₂**. Check: 64 + 8 + 2 + 1 = 75.

### Convert 110101 to decimal

| Bit (left to right) | 1 | 1 | 0 | 1 | 0 | 1 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Place value | 2⁵ | 2⁴ | 2³ | 2² | 2¹ | 2⁰ |
| Contribution | 32 | 16 | 0 | 4 | 0 | 1 |

The sum is **53₁₀**. Computers use binary because electronic circuits can reliably distinguish two voltage ranges and treat them as 0 and 1.
