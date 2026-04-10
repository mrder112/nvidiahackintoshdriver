# BIOS чек-лист перед настройкой OpenCore

- UEFI Boot: Enabled
- Secure Boot: Disabled
- Fast Boot: Disabled
- SATA Mode: AHCI (не RAID/RST/VMD)
- CFG Lock: Disabled (если есть)
- VT-d: Disabled на первичный запуск (или корректный quirk)
- iGPU/IGD: Enabled
- DVMT Pre-Alloc: 64M/128M (если пункт доступен)

> Если iGPU нельзя включить в BIOS, проект помечается high-risk: запуск возможен, но стабильная графика в macOS может быть недостижима.
