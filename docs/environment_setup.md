# How to set up the environment

For ongoing Git/ChatGPT collaboration, use a Git clone rather than an unzipped source snapshot. See [Workflow.md](Workflow.md) for the current exchange and review procedure. The instructions below describe the original environment; check existing tools before reinstalling.

1. Open the existing clone or clone the repo, for example to D:\My Documents\AltoMultiModalCorridor\AltoMultiModalCorridor

2. Cd to the top level: `cd "D:\My Documents\AltoMultiModalCorridor\AltoMultiModalCorridor"`

3. Install Ruby from https://rubyinstaller.org/downloads/. Choose the 3.1.7 version of the Ruby+Devkit install (you may need to look in the archives for this)

4. install Ruby+Devkit from RubyInstaller. choose MSYS2 and MINGW development toolchain when prompted.

5. Completely close *all* VSCode windows. You need to do this otherwise the powershell windows inside VSCode will not see the environmnet variables from the new Ruby install.

6. Open VSCode to the top level directory. Open a powershell terminal.

7. In VSCode, in the powershell terminal type:
```
ruby -v
gem -v
```
These command should work. They show that ruby and gem are installed. You want ruby -v to show 3.1.7.

If they work type:
```
gem install bundler
bundle -v
bundle install
bundle exec jekyll serve
```
Now, you should be up and running. 

Open a browser window to:
```
http://127.0.0.1:4000/AltoMultiModalCorridor/
```
Whenever you make changes locally restart 
```
bundle exec jekyll serve
```
after changing _config.yml, because Jekyll does not fully pick up config changes without a restart.

## Github
When you've pushed the site to github you can access it on github at:
```
https://altomultimodalpathway.github.io/AltoMultiModalCorridor/
```

## Script execution troubleshooting

The collaboration scripts are already installed in the Git clone. If Windows PowerShell blocks a trusted, reviewed script, use a process-scoped invocation such as:

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\Export-Repository.ps1
```

Do not change machine-wide execution policy. If organizational policy still blocks it, stop and investigate. See [Workflow.md](Workflow.md) for ordinary development, not the initial setup procedure above.
