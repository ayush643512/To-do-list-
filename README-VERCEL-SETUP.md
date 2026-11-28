# LifeFlow — Flutter Web deployment on Vercel

This kit is for an existing Flutter app. It does not replace or regenerate your frontend.

## 1. Put these files in the Flutter project root

The folder must contain `pubspec.yaml`. Add:

- `vercel-build.sh`
- `vercel.json`

Commit and push both files to the GitHub branch connected to Vercel.

## 2. Configure the Vercel project

Open **Vercel → LifeFlow → Settings → Build and Deployment**.

Use these settings:

- Framework Preset: **Other**
- Root Directory: the folder containing `pubspec.yaml`
- Build Command: `bash vercel-build.sh`
- Output Directory: `build/web`
- Install Command: leave empty / default

Save the settings.

Important: If `pubspec.yaml` is at the repository root, Root Directory should be `./`.
If it is inside a subfolder, select that subfolder instead.

## 3. Deploy

Go to **Deployments** and redeploy the latest commit (or push a new commit).

The build script downloads the Flutter stable SDK in the Vercel build environment, enables web support, runs `flutter pub get`, and runs `flutter build web --release`.

Vercel must publish only `build/web`, not the raw Dart source files.

## 4. Verify the build

In the deployment Build Logs, look for:

`Flutter Web build succeeded`

The output must include `build/web/index.html`.

## 5. If the build fails

- `pubspec.yaml was not found`: correct the Vercel Root Directory.
- Flutter/Dart dependency or SDK constraint error: inspect the first actual error in Build Logs and fix the project compatibility issue.
- Web plugin / `dart:io` error: the dependency or code is not web-compatible and needs a targeted fix.
- Missing asset: check that the asset exists and is declared under `flutter: assets:` in `pubspec.yaml`.

Do not delete the existing Flutter source code. Do not deploy the repository root as the static output directory.
