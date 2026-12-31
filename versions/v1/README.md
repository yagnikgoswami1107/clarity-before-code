# Clarity Before Code - Flutter UI proof

By Yagnik Goswami, Flutter developer in Adelaide.
Portfolio: https://yagnikgoswami1107.github.io/portfolio-website/
LinkedIn: https://www.linkedin.com/in/devyagnik/

## Purpose
A small polished Flutter screen that turns the 5 questions to ask before
building an app into a simple brief checker. A client answers each question
in plain words. The screen tracks progress, gives a plain verdict
(Still an idea, Getting clear, Ready to quote), and only enables the
clarity call button when all 5 answers are clear.

This is a self-directed proof build, not client work. No client code,
secrets, or private data are included.

## Research behind it (2026-12-31)
Topic of the day: clients, clarity before code.
1. Founder checklist before building an app: clear problem, first user,
   ranked must-have features, and what waits for version two.
   https://lveno.com/articles/what-to-prepare-before-building-an-app
2. Flutter product brief idea: turn a vague idea into a structured brief
   before architecture or code.
   https://skillmd.com/skills/yakoub-ai/flutter-product-brief
3. Freelance discovery guidance: problem first, MVP scope, what is out of
   scope, and who decides, before writing code.
   https://www.microhired.com/blog/freelance-developer-project-discovery

## Structure
- `lib/main.dart` - the full Flutter screen, Material 3, dark theme,
  lime accent, progress bar, question cards, verdict chip.
- `pubspec.yaml` - Flutter project settings, no third party packages.
- `web/index.html` - a standalone web demo of the same screen, so anyone
  can try it in a browser without installing Flutter.
- `screenshots/clarity-before-code-preview.png` - preview render of the
  screen design.
- `versions/v1/` - first version snapshot, kept as built.

## How to run
Flutter version:
1. Install Flutter from https://flutter.dev
2. Run `flutter create .` once in this folder to add platform folders.
3. Run `flutter run` for mobile, or `flutter run -d chrome` for web.

Web demo, no install:
Open `web/index.html` in any modern browser.

## Version history
- v1 (2026-12-31): first build. Five question cards, live progress,
  verdict chip, clarity call button gated on a complete brief,
  standalone web demo and preview screenshot.
