# Stellar Glasses

Talk to Claude through Meta glasses. Say "Stellar" or "Hey Stellar", ask, and hear the answer.
After an answer you have 25 seconds to keep talking without the name. Say "that's all" to end early.

An experiment, changed from [Nanke10/visionclaude-glasses](https://github.com/Nanke10/visionclaude-glasses), which comes from
[VisionClaude](https://github.com/mrdulasolutions/visionclaude) by MR Dula Solutions (MIT license, see LICENSE).
Not made or approved by Anthropic or Meta.

## Changes
- English, a "Stellar" wake word, and nothing is sent unless it was said to Stellar
- A picture is sent only when the words ask for one, such as "look" or "what do you see"
- Listening starts again by itself after a quiet spell
- Claude can read only the inbox folder and the chosen notes folder without asking

## Order
1. PC: double-click `windows\setup.cmd`
2. GitHub: Actions, Build iPhone app, Run workflow. Download `Stellar-iPhone-app`.
3. iPhone: install the .ipa file with Sideloadly
4. PC: double-click `windows\start.cmd` and leave it open
5. iPhone app, Settings: type the Host, Port 18790 and Token from the PC page. Tap Connect.

The glasses camera also needs Meta's Developer Mode, which needs Meta's 18 or over ID check. Voice should not. Not tested yet.
Never share the token, and never open port 18790 to the internet.
