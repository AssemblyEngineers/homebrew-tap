# Homebrew tap for Assembly

Install the `ae` command on macOS or Linux:

```sh
brew install AssemblyEngineers/tap/ae
```

Install Assembly Studio on a Mac with Apple silicon:

```sh
brew install --cask AssemblyEngineers/tap/assembly-studio
```

`brew upgrade` brings later releases of both. The guides are at [assemblyengine.org](https://assemblyengine.org).

If you installed `ae` with `install.sh` before, delete the link `~/.local/bin/ae`, so that your shell finds the one from Homebrew.

## After a release

Once the release is public, point the tap at it and push the change:

```sh
./update.py ae 0.5.2
./update.py studio 0.5.2
```

The script takes the checksums from the release's `SHA256SUMS`.
