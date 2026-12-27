# Homebrew tap

What [jdc-projects](https://github.com/jdc-projects) makes, for [Homebrew](https://brew.sh):

| Name | What it does | Runs on |
| --- | --- | --- |
| [`md-export`](https://md-export.jdc-projects.dev) | Converts Markdown to PDF, HTML or PNG | macOS on Apple processors, Linux |

To install one, such as `md-export`:

```bash
brew install jdc-projects/tap/md-export
```

Use that full name: it also tells Homebrew to trust this one formula. `brew update`, then `brew upgrade md-export` updates it, and `brew uninstall md-export` removes it.

## Changes and issues

Each project's releases write its formula here, so changes and issues belong in that project. The formula's first line says what writes it.

**To add a project**, put its formula in `Formula` and a line in the table above. The tests find it there, and run its own `test` too. To let its releases update it, give that project a deploy key of its own for this repository.
