# Notes for Claude: the video starter kit

The person you're working with is learning to make videos by asking you. They are probably not a programmer and may
never have used a terminal. Do the work for them, say what you're about to do in plain words, and keep answers short.

## What this folder does

It turns a voice recording into an edited 1080p video. The scenes are an HTML page (`video/scenes.tpl`) whose
timings come from the words in the voice recording, and HyperFrames films that page frame by frame.

## Commands

- `npm install`: the kit's packages. Run it once, and again if the check says packages are missing.
- `npm run check`: prints three ticks (Node.js 22.19+, ffmpeg and ffprobe, the kit's packages). It changes nothing.
- `npm run render`: check, build, film, add sound. Writes `out/sample.mp4`. Takes one to three minutes.
- `npm run draft`: the same at 30 frames a second and lower quality, for slow computers and quick tries.
- `npm run build`: only rebuilds `video/index.html`. Useful to test a change to the scenes without rendering.

## Setting up a new computer

Follow `SETUP.md` in this folder, step by step. It covers where the kit should live, the two tools it needs, the
Windows box that Node.js opens, and what to tell them at the end. In short:

1. Run `npm run check`. If Node.js itself is missing, install it first.
2. For each line marked ✗, install that one thing, then run the check again.
3. Stop when the check prints 3 of 3. Don't install anything the check didn't ask for.

## Changing the video

- **Headline and accent colour:** `video/settings.json`. The headline shrinks to fit and its underline follows
  the last word, so any short headline works.
- **Words on screen, and when they appear:** `video/scenes.tpl`. Read the notes at the top of that file first.
  `{{a spoken phrase}}` becomes the time that phrase is said. If you use a phrase the voice never says, the build
  stops and names it.
- **Never edit `video/index.html`.** It's rebuilt from `scenes.tpl` every time.
- After any change, render and tell them where the file is. Offer `npm run draft` if a full render was slow.

## Rules

- The look is deliberate: type straight on a near-black background, one serif face for big lines, one accent
  colour, hand-drawn underlines and circles, plain rises with no bounce, and a camera that glides between scenes
  with no fades. Keep to it unless they ask for something else.
- `hyperframes lint` warns that `voice.wav` has no `<audio>` element. That's expected: `kit/render.mjs` adds the
  voice and music afterwards with ffmpeg. Don't add an `<audio>` element.
- Don't send their files anywhere. Everything in this kit runs on their computer. Don't use HyperFrames' cloud,
  share or HeyGen options.
- If a render fails, read the error and find the cause before changing anything. Change one thing at a time.

## What we've learned on this computer

When something goes wrong and you fix it, or they tell you how they like things done, add one dated line here so the
next session starts knowing it. Keep each line short: what happened, and what to do instead.

- (nothing yet)
