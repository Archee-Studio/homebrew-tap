# homebrew-tap

What `brew install archee-studio/tap/...` reads.

| Path | Holds |
| --- | --- |
| `Formula` | one file for each command, such as `vellum.rb` |
| `Casks` | one file for each Mac app |

- Releases write the files in `Formula` and `Casks`. To change one, change the release that writes it.
- A formula names one version, and the checksum of every file it downloads.
- Add a tool to the README only when its repository is public.
- A `.gitkeep` leaves with the first real file in its folder.
- Commits and pull request titles read `type(scope): what changed`.
- Commits, pull requests and issues credit people only.
