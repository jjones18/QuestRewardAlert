# QuestRewardAlert

A World of Warcraft addon for TBC Classic Anniversary (2.5.5) that alerts you when you encounter a quest with important reward choices, so you don't accidentally pick the wrong one.

## Features

- Maintains an editable list of quests with notable reward choices
- Shows a prominent alert when you pick up or turn in a tracked quest
- Displays zone, reward types, and advice on which reward to pick
- Turn-in alerts are more urgent (red) with a sound effect to grab your attention
- Alerts also appear when selecting tracked quests in the quest log
- Draggable alert frame - move it wherever you want
- Covers all Outland zones and key dungeon quests

## Covered Zones

- Hellfire Peninsula
- Zangarmarsh
- Terokkar Forest
- Nagrand
- Blade's Edge Mountains
- Netherstorm
- Shadowmoon Valley
- Dungeon quests (Mana-Tombs, Caverns of Time, Sethekk Halls, Steamvault, Shattered Halls)

## Slash Commands

| Command | Description |
|---------|-------------|
| `/qra` | Show available commands |
| `/qra list` | List all tracked quests sorted by zone |
| `/qra test` | Show a test alert |

## Customizing the Quest List

The quest list is defined at the top of `QuestRewardAlert.lua`. To add or remove quests:

1. Open `QuestRewardAlert.lua` in a text editor
2. Find the `IMPORTANT_QUESTS` table near the top
3. Add a new entry following the existing format:
   ```lua
   ["quest name in lowercase"] = {
       zone = "Zone Name",
       rewards = "Short reward description",
       note = "Advice on which reward to pick",
   },
   ```
4. Save the file and type `/reload` in game

## Installation

1. Download or clone this repository
2. Copy the `QuestRewardAlert` folder to your WoW AddOns directory:
   ```
   World of Warcraft\_anniversary_\Interface\AddOns\QuestRewardAlert\
   ```
   The folder should contain `QuestRewardAlert.toc` and `QuestRewardAlert.lua`.
3. Restart WoW or type `/reload`

## Screenshots

When you pick up a tracked quest, you'll see an orange alert:

> **!! IMPORTANT QUEST REWARD !!**
> *Quest Name*
> Rewards: Trinkets
> Great for all roles. Pre-Raid BiS for tanks.
> Zone: Hellfire Peninsula

When you turn in a tracked quest, the alert turns red with a warning sound:

> **!! CHOOSE YOUR REWARD CAREFULLY !!**

## Credits

The quest list in this addon is based on the excellent TBC quest reward guide by **Jurdi**. Huge thanks for compiling this resource for the community.

- [TBC Prot Pal Quests and Rewards Spreadsheet](https://docs.google.com/spreadsheets/d/1YqYaLHYLBefBcNsvj-TWlbE_togoiC0k5fU0igDyS94/edit?gid=0#gid=0)
- [Video Guide](https://www.youtube.com/watch?v=WwNhrpFA-Qw)

## License

MIT License - see source files for details.

## Author

KindredTwitch
