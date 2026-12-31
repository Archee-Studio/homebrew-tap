# homebrew-tap

What `brew install archee-studio/tap/...` reads.

We build the agents that build the machines that build the world, so that more people get to build and more places get the pump. Its part: the tools come to the person, in one line.

| Path | Holds |
| --- | --- |
| `Formula` | one file for each command, such as `cadaver.rb` |
| `Casks` | one file for each Mac app |
| `.github/workflows/update.yml` | the tools it looks after, and when it looks |
| `.github/workflows/tool.yml` | takes one formula from the newest release, installs it on Mac and Linux, and saves it only if the tool works |

- Releases write the files in `Formula` and `Casks`. To change one, change the release that writes it.
- `update` runs every six hours. After a release, start it by hand: `gh workflow run update -R Archee-Studio/homebrew-tap`.
- GitHub stops the timer when nothing changes here for 60 days. Starting `update` by hand still works, and the Actions page turns the timer back on.
- A pull request from one of us runs nothing here. `gh workflow run update --ref BRANCH` tries it first, and saves to that branch.
- A formula names one version, and the checksum of every file it downloads.
- Add a tool to the README only when its repository is public.
- A `.gitkeep` leaves with the first real file in its folder.
- Commits and pull request titles read `type(scope): what changed`.
- Commits, pull requests and issues credit people only.

## Around it

| Repository | How it connects |
| --- | --- |
| [archee-studio](https://github.com/Archee-Studio/archee-studio) | `archee`, the app and the command |
| [arc](https://github.com/Archee-Studio/arc) | writes `arc.rb` in each release |
| [anticook](https://github.com/Archee-Studio/anticook) | writes `anticook.rb` in each release |
| [scoop-bucket](https://github.com/Archee-Studio/scoop-bucket) | the same for Windows |
| [cadaver](https://github.com/Archee-Studio/cadaver) | `cadaver`, the drawing engine |
