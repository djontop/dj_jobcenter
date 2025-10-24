# 🏢 DJ Job Center

A comprehensive job selection system for QBCore FiveM servers with an interactive NPC and modern UI interface.

## 📋 Description

DJ Job Center provides players with an intuitive way to browse and select jobs in your FiveM server. Features a configurable NPC placement, detailed job descriptions, real-time paycheck information, and confirmation dialogs to prevent accidental job changes.

## ✨ Features

- **Interactive NPC** - Fully customizable job center NPC with configurable location and appearance
- **Modern UI** - Clean context menu interface using ox_lib for seamless user experience
- **Real-time Paycheck Display** - Shows actual payment amounts from QBCore job configuration
- **Job Confirmation** - Alert dialog showing current vs. new job before confirming changes
- **Detailed Job Information** - Each job displays name, description, icon, and salary
- **Target System Integration** - Uses ox_target for smooth NPC interactions
- **Configurable Jobs** - Easy-to-edit job list with custom icons and descriptions
- **Notification System** - Success notifications using ox_lib notify
- **NPC Cleanup** - Proper entity deletion on resource stop

## 📦 Dependencies

- [qb-core](https://github.com/qbcore-framework/qb-core)
- [ox_lib](https://github.com/overextended/ox_lib)
- [ox_target](https://github.com/overextended/ox_target)

## 🔧 Installation

1. Download the resource and place it in your server's `resources` folder
2. Rename the folder to `dj_jobcenter` (or your preferred name)
3. Add `ensure dj_jobcenter` to your `server.cfg`
4. Configure the NPC location and jobs in `config.lua`
5. Restart your server

## ⚙️ Configuration

### NPC Settings

```lua
Config.NPC = {
    model = 'a_m_m_business_01',                    -- Ped model
    coords = vector4(-265.0, -963.6, 31.22, 207.5), -- X, Y, Z, Heading
    scenario = 'WORLD_HUMAN_CLIPBOARD'               -- NPC animation
}
```

### Job Configuration

```lua
Config.Jobs = {
    {
        name = 'police',                              -- Job name (must match QBCore jobs)
        label = 'Police Officer',                     -- Display name
        description = 'Protect and serve the city',  -- Job description
        icon = 'shield-halved'                        -- Font Awesome icon
    },
    -- Add more jobs...
}
```

## 🎮 Usage

1. Players approach the Job Center NPC
2. Use ox_target (third-eye) to interact with the NPC
3. Browse available jobs with descriptions and paychecks
4. Select a job to view confirmation dialog
5. Confirm job change to update employment status

## 🎨 Customization

### Adding New Jobs

Edit `config.lua` and add jobs to the `Config.Jobs` table:

```lua
{
    name = 'jobname',
    label = 'Job Label',
    description = 'Job description here',
    icon = 'font-awesome-icon'
}
```

### Changing NPC Location

Update the coordinates in `config.lua`:

```lua
coords = vector4(x, y, z, heading)
```

Use `/vector4` or similar command to get your desired location.

### Custom Icons

Use [Font Awesome](https://fontawesome.com/icons) icon names without the `fa-` prefix.

## 📸 Preview

- Interactive NPC with clipboard animation
- Context menu showing all available jobs
- Job information including paycheck amounts
- Confirmation dialog preventing accidental changes
- Success notifications on job change

## 🐛 Known Issues

None currently reported.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

## 💬 Support

For support, please open an issue on GitHub.

## 📌 Credits

- **Developer**: DJ
- **Framework**: QBCore
- **Libraries**: ox_lib, ox_target

---

**Version**: 1.0.0  
**Last Updated**: 2025