# Previewing the website locally

This site is built by **Jekyll**, a program that turns the Markdown files here
(`_pages/about.md`, `_publications/`, …) into web pages. GitHub runs Jekyll
for you every time you push, so the live site needs nothing on your computer.
To see changes *before* pushing, you run Jekyll yourself, and that needs the
setup below.

## Day to day: start the preview

There is one shortcut per system; both do the same thing.

- **Windows:** in a terminal in this folder type `.\serve`, or double-click
  `serve.cmd` in File Explorer.
- **Linux / macOS:** in a terminal in this folder type `./serve.sh`.
- **VS Code (any system)**, with `resume-website.code-workspace` open:
  **Terminal → Run Task… → Preview website** picks the right one.

The first build takes about half a minute. Your browser then opens
http://localhost:4000. Leave the window running while you edit: saving a page
rebuilds the site and refreshes the browser by itself.

- **Stop it:** press `Ctrl+C` in that window (answer `Y` if asked).
- **Edited `_config.yml`?** Stop and start it again; that file is read only
  at startup.

Nothing you do in the preview changes the live site. That only changes when
you commit and push.

## What is installed on this Windows PC, and why

| What | Where | What it is for |
|---|---|---|
| Ruby 3.3 | `C:\Ruby33-x64` | The programming language Jekyll is written in. |
| MSYS2 / MINGW toolchain | `C:\Ruby33-x64\msys64` | A C compiler. A few Ruby packages are compiled during install. |
| Bundler | inside Ruby | Installs the exact package versions listed in `Gemfile.lock`. |
| Jekyll and its plugins ("gems") | inside Ruby | Builds the site. Listed in `Gemfile`; the `github-pages` gem pins the same versions GitHub uses. |

Ruby's folder `C:\Ruby33-x64\bin` was also added to your user PATH, so
terminals can find `ruby`. Terminals inside VS Code only see that after VS
Code is fully restarted. `serve.cmd` adds it itself if it is missing.

`Gemfile` gained one line, `gem "webrick"`. Ruby 3 no longer includes the
small web server Jekyll uses to serve the preview. It does no harm on GitHub.

## Setting this up on Linux or macOS

You need Ruby (3.x), its development headers and a C compiler.

1. **Install Ruby:**
   - Ubuntu / Debian:
     ```bash
     sudo apt install ruby-full build-essential zlib1g-dev
     ```
   - macOS (with [Homebrew](https://brew.sh)): `brew install ruby`, then
     follow the note it prints about adding Ruby to your PATH.
2. **Install gems in your home folder** instead of system-wide (avoids `sudo`
   for every install). Add these two lines to `~/.bashrc` (or `~/.zshrc` on
   macOS), then open a new terminal:
   ```bash
   export GEM_HOME="$HOME/gems"
   export PATH="$HOME/gems/bin:$PATH"
   ```
3. **Install Bundler:** `gem install bundler`
4. **Start the preview:** `./serve.sh`. The first run installs the site's
   packages (a few minutes), then starts the site. If it says "Permission
   denied", run `chmod +x serve.sh` once, or start it with `bash serve.sh`.

## Setting this up on Windows (new computer, or after a reinstall)

Run these in PowerShell, one step at a time.

1. **Install Ruby with its build tools:**
   ```powershell
   winget install RubyInstallerTeam.RubyWithDevKit.3.3
   ```
2. **Put Ruby on your PATH**, if `ruby -v` in a *new* terminal says "not
   recognized":
   ```powershell
   [Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path','User') + ';C:\Ruby33-x64\bin', 'User')
   ```
   Then restart VS Code (all windows) and check with `ruby -v`.
3. **Install the compiler toolchain:**
   ```powershell
   ridk.cmd install
   ```
   Type `3` and Enter. When the menu shows again, press Enter on an empty line
   to finish.
4. **Start the preview:** `.\serve`. The first run installs Bundler's
   packages (a few minutes), then starts the site.

## When something goes wrong

- **"… cannot be loaded because running scripts is disabled"**: PowerShell
  blocks `.ps1` scripts by default. Add `.cmd` or `.bat` to the command
  (`ridk.cmd`, `gem.cmd`, `bundle.bat`), or allow local scripts once with
  `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.
- **"ruby is not recognized"**: see step 2, and restart VS Code.
- **`bundle install` fails on versions**: delete `Gemfile.lock` and run
  `.\serve` again.
- **"Address already in use"**: a preview is already running in another
  window. Use that one, or stop it with `Ctrl+C` first.
- **A page looks stale**: stop the preview, delete the `_site` folder (it is
  regenerated), and start again.

## Command reference

`serve.cmd` and `serve.sh` both run this, which you can also type yourself:

```powershell
bundle exec jekyll serve --config _config.yml,_config.dev.yml --livereload --open-url
```

- `bundle exec` uses the package versions pinned in `Gemfile.lock`.
- `--config _config.yml,_config.dev.yml` loads the dev settings on top of the
  real ones (links point to localhost, analytics off).
- `--livereload` refreshes the browser when you save.
- `--open-url` opens the browser when the site is ready.
