# Installing the video kit on a new computer (notes for Claude)

Someone has asked you to install this kit for them. They are probably not a programmer and may never have used a
terminal. Do every step yourself. Before each step, say in one plain sentence what you're about to do. Never ask them
to type a command.

- Kit page: `https://github.com/james-lightman/video-kit`
- Kit files as one zip: `https://github.com/james-lightman/video-kit/archive/refs/heads/main.zip`

These notes are for Windows 10 and 11, which is what the kit was tested on. On a Mac the steps are the same with
Homebrew (`brew install node ffmpeg`) in place of winget, but that route is untested.

## 1. Choose the folder

1. If they named a folder, use it.
2. Otherwise, if the folder this session is working in is empty and its full path is shorter than 60 characters, use it.
3. Otherwise use a new folder called `video-kit` in their user folder (`%USERPROFILE%\video-kit`).

Two things break the kit, so check both before going on:

- **A long path.** The folder's full path must be shorter than 90 characters.
- **A synced folder.** Don't put it inside OneDrive, Dropbox or Google Drive. Desktop and Documents are often inside
  OneDrive on Windows.

If the folder already holds a `package.json` named `video-starter-kit`, the kit is already there: skip to step 3. If it
holds anything else, stop and ask where they'd like the kit instead.

## 2. Get the files

In PowerShell, with the folder from step 1:

```powershell
$kit = "<the folder>"
$zip = Join-Path $env:TEMP "video-kit.zip"
$ProgressPreference = "SilentlyContinue"
Invoke-WebRequest -Uri "https://github.com/james-lightman/video-kit/archive/refs/heads/main.zip" -OutFile $zip
Expand-Archive -Path $zip -DestinationPath $kit -Force
Remove-Item $zip
```

The zip may unpack into one inner folder. If `package.json` isn't at the top of the kit folder, move everything from
the inner folder up one level and remove the empty inner folder. When you're done, `package.json`, `README.md` and
`kit\check.mjs` sit directly in the kit folder.

## 3. Install the two tools, only if they're missing

Check first. Install only what's missing or too old.

| Tool | Check | Needs | Install |
|---|---|---|---|
| Node.js | `node --version` | 22.19 or newer | `winget install --id OpenJS.NodeJS.LTS -e --accept-source-agreements --accept-package-agreements` |
| ffmpeg | `ffmpeg -version` and `ffprobe -version` | any recent version | `winget install --id Gyan.FFmpeg -e --accept-source-agreements --accept-package-agreements` |

- **Say what each install is before you run it:** the tool's name, that it comes from Windows' own package manager,
  and that the command accepts the installer's licence terms. Go ahead only when they've said yes. The app's own
  permission prompt counts as their yes.
- **Node.js opens a Windows box** asking "Do you want to allow this app to make changes to your device?". It
  sometimes opens behind other windows, and the install waits for it without printing anything. Tell them to look
  for it on the taskbar and choose Yes.
- **A new tool isn't visible to this session straight away.** Put this line at the start of every later command in
  this session, so it sees what was just installed:

  ```powershell
  $env:Path = [Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [Environment]::GetEnvironmentVariable("Path","User")
  ```

  If a tool still isn't found after that, don't reinstall it. Ask them to close the Claude app, open it again, open
  the kit folder and say "carry on setting up the video kit".
- **If `winget` itself isn't found,** stop and tell them. The fix is to install "App Installer" from the Microsoft
  Store, then ask you again.

## 4. Install the kit's own packages and run the check

In the kit folder:

```powershell
npm install
npm run check
```

The check prints one line per requirement and ends with "3 of 3" when everything is ready. For any line marked ✗,
do what that line says, then run the check again. Don't install anything the check didn't ask for.

## 5. Hand over

1. If you're able to move this session into the kit folder, do it.
2. Tell them, in three short lines:
   - where the kit is (the full folder path);
   - that the check shows three ticks;
   - what to say next: **"Render the sample video."**
3. Tell them how to come back another day: open the Claude app, go to the Code tab and choose that folder.
4. If anything went wrong on the way and you fixed it, add one dated line under "What we've learned on this computer"
   in the kit's `CLAUDE.md`.
5. Stop there. Don't render until they ask.

## Rules

- Install nothing else: no git, no Python, no editor, no global npm packages.
- Change no system settings.
- Send none of their files anywhere. After the download, everything runs on their computer.
- If the same step fails twice in the same way, stop. Show them the error and what you tried, and point them to the
  community's help thread.
