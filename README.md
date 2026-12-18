# Video starter kit

This folder turns a voice recording into an edited video. You don't edit anything by hand. You ask Claude, and Claude
runs the kit.

Out of the box it makes one 30-second sample video, so you can see the whole thing work before you make your own.

## What you need

- **A computer** running Windows 10 or 11. (Mac and Linux should work the same way, but this version was only tested
  on Windows.)
- **Claude.** The desktop app with the Code tab is the easy route. If your plan has no Code tab, use the
  "Without the Code tab" steps at the bottom.
- **About 1 GB of free disk space**, and an internet connection the first time.

Claude installs everything for you: this kit, Node.js, ffmpeg and the kit's own packages. You don't download or unzip
anything yourself.

**Claude, if you've been asked to install this kit: follow `SETUP.md`.**

## Start here

1. Open the Claude desktop app and go to the Code tab.
2. Say: **"Install the video kit from https://github.com/james-lightman/video-kit and set up everything it needs. Stop when its check shows three
   ticks."**
   Claude fetches the kit, puts it in a folder called `video-kit` and installs what's missing. It asks before each
   install. Read what it asks, then approve it.
3. Say: **"Render the sample video."**
   It takes a minute or two. The video lands in the kit's `out` folder as `sample.mp4`.
4. Say: **"Change the headline to ___ and the accent colour to ___, then render again."**
   That one is yours.

To come back another day, open the Code tab and choose the `video-kit` folder. Claude tells you where it put it.

## What's in the folder

| Path | What it is |
|---|---|
| `video/script.txt` | The words of the sample video |
| `video/voice.wav` | The voice recording |
| `video/words.json` | When each word is spoken. This is how the pictures stay in time with the voice |
| `video/settings.json` | The headline and the accent colour. The first things to change |
| `video/scenes.tpl` | The scenes: what appears on screen, and on which spoken words |
| `video/assets/` | The background music and the film grain |
| `kit/` | The three small programs that check, build and render |
| `out/` | Your finished videos |
| `CLAUDE.md` | Notes Claude reads every time. It also writes down what it learns here |
| `SETUP.md` | The steps Claude follows to install the kit on a new computer |

## The three commands

Claude runs these for you, but there's nothing secret about them.

| Command | What it does |
|---|---|
| `npm run check` | Looks for the three things the kit needs and prints a tick for each. It changes nothing |
| `npm run render` | Builds the video and saves `out/sample.mp4` |
| `npm run draft` | The same, quicker and rougher. Use it on a slow computer or while you're trying things |

## If something goes wrong

Copy the error to Claude and say: **"Here's the error. Work out the cause before you change anything."**

Most first-time problems are one of these:

- **A long folder path, or a folder inside OneDrive.** Ask Claude to move the kit to a short path outside OneDrive.
- **Node.js is waiting for a Windows box.** Look on the taskbar for "Do you want to allow this app to make changes?"
  and choose Yes.
- **A tool was installed but the terminal can't see it yet.** Close the Claude app, open it again, and re-run the check.
- **The first render seems stuck.** The first one downloads a small browser that films the page. Give it a few minutes.

## Without the Code tab

Claude in a normal chat can't reach your computer, so you do the typing. Download the kit's zip from https://github.com/james-lightman/video-kit/archive/refs/heads/main.zip,
unzip it into a folder with a short name such as `C:\video-kit`, then open a terminal in that folder and paste these
one at a time. If one prints an error, paste the error into a Claude chat and ask what to do.

```
npm install
```

```
npm run check
```

```
npm run render
```

You need Node.js 22.19 or newer and ffmpeg installed first. Ask Claude in chat: "How do I install Node.js and ffmpeg
on my computer?" and tell it whether you're on Windows or Mac.

## Credits

The renderer is HyperFrames (Apache 2.0). Animation is GSAP. The fonts are Instrument Serif, Geist and Caveat (SIL Open
Font Licence). All of them are installed from their own packages by `npm install`; none are copied into this kit.

## Licence

The kit's code is under the MIT licence (see `LICENSE`): use it and change it freely for your own videos. The sample
voice recording is only there so the sample renders. Please don't use that voice in your own videos.
