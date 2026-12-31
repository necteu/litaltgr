# Surinkimas

## Linux (taip daromi leidimai)

```
apt install wine64 msitools wixl p7zip-full
./build.sh 2.0
```

- DLL'us iš `LitAltGr.klc` sukompiliuoja Microsoft `kbdutool.exe` iš MSKLC 1.4 (per wine; MSKLC parsisiunčiamas automatiškai į `.tools/`): `i386`, `amd64` ir `wow64` (32 bitų programoms 64 bitų Windows).
- MSI surenka `wixl` iš `installer/litaltgr-x64.wxs` ir `-x86.wxs`. x64 MSI deda `amd64` DLL į System32, `wow64` DLL į SysWOW64 ir registruoja išdėstymą `HKLM\SYSTEM\CurrentControlSet\Control\Keyboard Layouts\a0270427` (Layout Id `0a27`).
- Rezultatas `dist/litaltgr.zip`: abu MSI ir `ijungti.cmd` (prideda išdėstymą vartotojo kalbų sąraše, `0427:A0270427`).
- Leidimas: GitHub Release `vX.Y` su `litaltgr.zip`. nect.eu/atsisiusti jį pasiima svetainės diegimo metu.

## Windows (MSKLC GUI)

1. Įdiekite [MSKLC 1.4](https://www.microsoft.com/en-us/download/details.aspx?id=102134) (reikia .NET Framework 3.5).
2. File → Load Source File → `LitAltGr.klc` → Project → Validate Layout → Build DLL and Setup Package.

## Pastabos

- Vidinis vardas `LitAltGr` — MSKLC riboja iki 8 simbolių. Windows rodomas `LitAltGrNect`.
- Prieš diegiant naują versiją seną pašalinkite ir perkraukite Windows — kitaip Explorer laiko seną DLL ir gali nulūžti.
- `LitAltGr.klc` — UTF-16 LE su CRLF. Redaguojant koduotę palikite.
