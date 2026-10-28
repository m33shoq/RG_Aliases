<div align="center">

# Rak Gaming Aliases

[![Build Status](https://github.com/WeakAuras/WeakAuras2/workflows/CI/badge.svg)](https://github.com/m33shoq/RG_Aliases)

</div>

**Rak Gaming Aliases allows you to change nicknames of players on popular unit frames addons**

![image](https://github.com/user-attachments/assets/57e1bc28-077c-450c-8772-aa9c6faaa1e5)
![image](https://github.com/user-attachments/assets/d9ee12b9-ddc4-4e1e-ad75-f962175290e8)

Currently supported addons:
- Default Blizzard frames
- Cell
- ElvUI
- Grid2
- KHMRaidFrames
- MRT Note & Raid Cooldowns (except WoW Forever)
- Shadowed Unit Frames
- ShestakUI
- WeakAuras
- M33kAuras and ForeverAuras
- DandersFrames
- Unhalted Unit Frames

[Guide on how to setup compatible addons](https://github.com/m33shoq/RG_Aliases/wiki/Setup-guide)<br>
[Гайд по настройке совместимых аддонов RU](https://github.com/m33shoq/RG_Aliases/wiki/Setup-guide-RU)


Available slash commands:<br>
/rgalias opt, /rgalias options - Open options<br>
/rgalias default - Reset Alts Database<br>
/rgalias request - Request Alts Database from group leader<br>
/rgalias send - Send Alts Database to group<br>
/rgalias add name1 alias - Add name1 as alias to Alts Database<br>
/rgalias remove name1 - Remove name1 from Alts Database<br>
/rgalias enable module - Enable module<br>
/rgalias disable module - Disable module<br>
/rgalias status - Show current settings<br>

## WoW Forever

Regional names are supported automatically when `RegionalUniqueNamesEnabled()` is enabled. Use the complete character name as the alias key: `John Smith` and `John Jones` can have different aliases. Existing first-name entries are kept but are not used as a fallback for a full name.

Separate characters with commas when importing aliases. Spaces inside a name are preserved, and spreadsheet tabs between character columns are also accepted:

```text
Nick - John Smith, Jane Doe
Other - John Jones
```

Exports use the same comma-separated format. Alias identifiers in imports and slash commands remain single words. Commands accept complete character names:

```text
/rgalias add John Smith Nick
/rgalias get John Smith
/rgalias remove John Smith
```

The existing WeakAuras module setting also controls M33kAuras and ForeverAuras. The first enabled, loadable addon is selected in this order: M33kAuras, ForeverAuras, WeakAuras.

MRT Note and MRT Cooldowns alias replacement is disabled on WoW Forever. Other clients retain their existing MRT integration, name/realm handling and whitespace-separated import formats.
