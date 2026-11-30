# rufus

Bootable USB creation reference (`pbatard/rufus` / `rufus.ie`, **`v4.16`** stable) covering GPT/UEFI and MBR/BIOS layouts, AMI NTFS firmware bug workarounds, and USB 3.2/4.0/4.1 speed reporting.

> [!WARNING]
> Always double-check the target USB drive letter and verify ISO SHA-256 checksums (`scripts/Verify-IsoHash.ps1`) before starting a write pass.

<img width="600" height="600" alt="images1" src="https://github.com/user-attachments/assets/523dce4a-747f-41b4-a0eb-ec102f53f17e" />
<img width="1060" height="790" alt="images2" src="https://github.com/user-attachments/assets/7522dafc-0541-47fa-a8b4-d9ca263b79f8" />
<img width="1060" height="790" alt="images3" src="https://github.com/user-attachments/assets/7c37e6dd-eb4d-4025-8ff9-6c9f4b7c73f5" />

<sub>Device selection, GPT/UEFI partition scheme, and ISO write controls</sub>

## What Shipped in Rufus `4.16`

- **AMI NTFS Firmware Bug Workaround**: Fixes runtime UEFI media validation across millions of motherboards shipping broken AMI NTFS drivers, plus CA 2023 file handling and updated Microsoft DBX URLs.
- **High-Speed USB Reporting**: Accurately reports USB 3.2 (`20 Gbps`), USB 4.0 (`40 Gbps`), and USB 4.1 (`80 Gbps`) links.
- **GRUB 2.16 & QoL Fixes**: Updates embedded GRUB to `2.16` and `libcdio`, restores the classic right-click context menu option, fixes `Write as ESP` 1 GB sizing, drops Group Policy format-prompt suppression, and fixes WUE timezone duplication + dots in local usernames.

<img width="1081" height="764" alt="images4" src="https://github.com/user-attachments/assets/6148286d-5152-4ff7-8dbe-e272eb4958d6" />
<img width="529" height="600" alt="images5" src="https://github.com/user-attachments/assets/789764f1-3c96-47ee-821b-33e086508980" />
<img width="1018" height="1234" alt="images6" src="https://github.com/user-attachments/assets/15066e5d-bddc-4708-a412-c2dd71d6c23f" />

<sub>UEFI:NTFS validation, GRUB 2.16, and WUE customization toggles</sub>

## Pre-Flash ISO Verification

```powershell
.\scripts\Verify-IsoHash.ps1 -IsoPath .\installer.iso
```

<img width="504" height="731" alt="images7" src="https://github.com/user-attachments/assets/bd143f66-e1dc-4d70-a5ef-202ca1fbc566" />
<img width="404" height="525" alt="images8" src="https://github.com/user-attachments/assets/5b81d62d-6245-43f8-8713-1e77a7b8467c" />
<img width="602" height="509" alt="images9" src="https://github.com/user-attachments/assets/e2857515-8466-4044-93e8-9ee09ed002f7" />
<img width="739" height="415" alt="images10" src="https://github.com/user-attachments/assets/80394e85-62a8-4bd3-bf90-9b341f2a442c" />

<sub>Write progress, USB speed reporting, and completion logs</sub>
