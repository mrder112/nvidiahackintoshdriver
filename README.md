# nvidiahackintoshdriver

Репозиторий переведен в практичный формат работ для ноутбука с GTX 1650:

- фокус на рабочем Hackintosh через Intel iGPU;
- отдельная исследовательская ветка для диагностического dGPU-stub (без обещаний нативного ускорения GTX 1650);
- чек-лист BIOS и скрипт сбора аппаратной диагностики.

## Содержимое

- `docs/TECH_SPEC_RU.md` — ТЗ и критерии готовности.
- `oc/BIOS_CHECKLIST_RU.md` — обязательные BIOS настройки.
- `tools/collect_hardware.sh` — сбор базового hardware-отчета.

## Быстрый старт

```bash
./tools/collect_hardware.sh
```

После запуска приложите `hardware-report/report.txt` и текущий `EFI/config.plist`.
