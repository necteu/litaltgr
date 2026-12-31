# Building from source

The layout is built with Microsoft Keyboard Layout Creator (MSKLC) 1.4 on Windows.

1. Install [MSKLC 1.4](https://www.microsoft.com/en-us/download/details.aspx?id=102134). It needs .NET Framework 3.5, which Windows offers to enable on first start.
2. File → Load Source File → `LitAltGr.klc`.
3. Project → Validate Layout. Warnings are fine, errors are not.
4. Project → Build DLL and Setup Package. The output folder `litaltgr` appears in Documents.
5. Zip the whole output folder as it is. The MSI files are not self-contained: they need the `amd64`, `i386`, `ia64` and `wow64` folders next to them.

## Notes

- The internal layout name (`LitAltGr`) is limited to 8 characters by MSKLC. The name shown in Windows is `LitAltGrNect`.
- Before installing a rebuilt version, uninstall the previous one and restart Windows. Otherwise Explorer keeps the old DLL loaded and can crash when the layout is selected.
- `LitAltGr.klc` is UTF-16 LE with CRLF line endings. Keep that encoding when editing.
