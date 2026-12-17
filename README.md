# JARVIS for Android

A native Android personal-assistant starter built with Kotlin and Jetpack Compose. It begins with a combined chat-and-voice interface, Android speech recognition, and text-to-speech.

## Preview gallery

> These are illustrative concept previews showing the intended JARVIS visual direction. They are not screenshots captured from a running Android build.

| JARVIS chat | Plugin Deck |
|---|---|
| <img src="docs/images/jarvis-chat-preview.svg" alt="Illustrative JARVIS chat interface preview" width="320"> | <img src="docs/images/jarvis-plugin-deck-preview.svg" alt="Illustrative JARVIS Plugin Deck preview" width="320"> |

<p align="center">
  <img src="docs/images/jarvis-water-tracker-preview.svg" alt="Illustrative JARVIS water tracker preview" width="320">
</p>

## Current starter features
- Native Compose chat screen with dark, cyan-accented JARVIS styling.
- Text input and message history in the current app session.
- Voice input using Android `SpeechRecognizer` (requires microphone permission and a compatible recognition service).
- Spoken assistant replies using Android `TextToSpeech`.
- Microphone permission request flow and cleanup for speech services.
- Basic phone commands for launching supported apps/settings, opening the dialler, opening the messaging composer, setting an alarm, and searching the web.
- A local demo responder so the interface can be exercised without an API key.
- A Plugin Deck listing all 13 uploaded plugin ideas with example prompts.
- Water tracker with a locally stored daily total (automatically resets when the calendar date changes) and saved daily goal.
- Android intent/share-sheet adaptations for YouTube search, camera launch, Play Store search, notification settings, sharing a message draft, and preparing a sample CSV.
- Guided placeholders for document review, quizzes, screen recording, screenshot annotation, notification reading, and desktop game updates.

## Uploaded plugin compatibility

The uploaded `.py` files are desktop plugins, not Android plug-ins that can be copied into a Kotlin app. Several depend on Windows APIs, desktop screen/window automation, Python packages, or a Gemini model/API key. This Android app ports selected user-facing ideas; it does not execute the original Python scripts.

| Uploaded plugin | Android starter status |
|---|---|
| `_template.py` | Reference template only; not a feature |
| `water_reminder.py.py` | Local daily water logging and goal; scheduled reminders are not implemented |
| `youtube_control.py` | YouTube search/opening works; cross-app playback control is not implemented |
| `calorie_counter.py` | Opens camera; food recognition/calorie estimation is not implemented |
| `document_review.py` | Placeholder; requires AI connection and document import |
| `excel_writer.py` | Shares a sample CSV draft; full workbook/chart export is not implemented |
| `game_updater.py` | Opens Play Store search; Steam/Epic desktop updater is not an Android feature |
| `notification_reader.py` | Opens notification settings; reading notifications requires a dedicated user-granted Notification Listener service |
| `quiz.py` | Placeholder; question generation/marking requires an AI connection |
| `screen_recorder.py` | Placeholder; Android MediaProjection consent flow is not implemented |
| `screenshot_annotate.py` | Placeholder; screen capture and annotation workflow are not implemented |
| `wake_up.py` | Manual mic button is available; always-on wake-word detection is not enabled |
| `discord_messenger.py` | Share-sheet draft only; no automated Discord UI control or auto-send |
| `chat_takeover.py` | Draft-only safety guidance; no background monitoring or automatic replies |

Privacy-sensitive actions are not automated silently: calling and messaging open user-controlled screens, notification access requires Android settings consent, and screen capture requires a system prompt. The app does not secretly read messages or send replies.

## Build and run

This is an Android/Kotlin project; it does not use Python `main.py` or `setup.py`.

### Windows
1. Install Android Studio and Android SDK Platform 35.
2. Open the project folder in Android Studio and allow Gradle sync.
3. Or run `gradlew.bat test assembleDebug` from Command Prompt or PowerShell. The first run downloads Gradle 8.9.
4. Install the debug APK at `app/build/outputs/apk/debug/app-debug.apk` on an Android device, or press Run in Android Studio.

### macOS / Linux
1. Install Android Studio, Android SDK Platform 35, and Java 17.
2. Run `chmod +x gradlew` once, then `./gradlew test assembleDebug`.
3. Install `app/build/outputs/apk/debug/app-debug.apk` on a device or emulator.

The Gradle bootstrap scripts download Gradle 8.9 on first use. Android SDK components must still be installed separately. Build success has not yet been confirmed on a device in this repository.

## Important scope notes

This is a starter implementation, not a finished full-featured assistant. A real AI provider, durable memory, integrated web research, scheduled reminders, always-on wake-word service, and several plugin workflows still need implementation. The chat responder is local demo logic, not an LLM. Do not treat the concept preview images as screenshots of a running build.

## Next milestones
1. Add a secure backend proxy for AI chat (never embed a production API secret in the APK).
2. Add persistent, user-controlled memory with delete/export controls.
3. Add opt-in web search and scheduled reminders.
4. Implement Android-specific plugin workflows with explicit permission and confirmation gates.
5. Add automated UI tests and device/emulator build validation.
