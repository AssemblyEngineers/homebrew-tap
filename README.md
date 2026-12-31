# Homebrew tap for Assembly

[Assembly Engine](https://github.com/AssemblyEngineers/assembly-engine) builds in Minecraft from
code, and [Assembly Studio](https://github.com/AssemblyEngineers/assembly-studio) is its desktop
app. This tap installs both with [Homebrew](https://brew.sh).

<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="images/assembly-engine-dark.svg">
    <img src="images/assembly-engine-light.svg" alt="Assembly Engine" height="56">
  </picture>
</p>

The `ae` command, for macOS and Linux:

```sh
brew install AssemblyEngineers/tap/ae
```

<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="images/assembly-studio-dark.svg">
    <img src="images/assembly-studio-light.svg" alt="Assembly Studio" height="56">
  </picture>
</p>

The desktop app, for Macs with Apple silicon. It comes with the engine:

```sh
brew install --cask AssemblyEngineers/tap/assembly-studio
```

## Update

`brew upgrade` brings later releases of both.

If you installed `ae` with `install.sh` before, delete the link `~/.local/bin/ae`, so that your shell finds the one from Homebrew.

## Learn to use them

Start with [your first plan](https://assemblyengine.org/docs/latest/guides/first-plan/) in the terminal, or [open the sample in Studio](https://assemblyengine.org/docs/latest/guides/install-studio/).

## After a release

Once the release is public, point the tap at it and push the change:

```sh
./update.py ae 0.5.2
./update.py studio 0.5.2
```

The script takes the checksums from the release's `SHA256SUMS`.
