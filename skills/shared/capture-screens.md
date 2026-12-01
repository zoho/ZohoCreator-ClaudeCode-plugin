# Capturing app screens

Shared by `app-user-guide` and `app-demo-video`; read it before taking any screenshot of a live Zoho Creator app.

- **Live app:** confirm the app exists with `zohocreator list-apps`, let the user sign in to Zoho themselves, add sample records (fictional names, `example.com` emails) only after a clear yes and list them afterwards, and if a plan limit blocks a save, stop and say so instead of working around it or showing a success that didn't happen.
- **Capture:** use Claude in Chrome, working only in tabs you open, and capture each screen with `zoom` on a region that leaves out the plan banner and the signed-in user's name and photo; if Chrome isn't connected, help the user install the Claude extension from the Chrome Web Store (publisher Anthropic, same claude.ai account) before falling back to the built-in browser pane or the user's own region screenshots saved as PNG.
- **Quality:** keep PNG, never upscale, and check the width with `node -e "console.log(require('fs').readFileSync(process.argv[1]).readUInt32BE(16))" <file>`: at least 1,400 px for a full-width guide image, 800 px for a close-up, 1,600 px for a video scene that pans.
- **Privacy:** look at every image before using it and recapture any that shows a real name, email, photo or banner.
- **Record and clean up:** write `shots/manifest.json` (file, screen, state shown, width, height, sample data or not, notes), then tell the user which sample records remain and offer to remove them.
