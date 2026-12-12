# reStructuredText [![Build + Test](https://github.com/vale-cli/reStructuredText/actions/workflows/main.yml/badge.svg)](https://github.com/vale-cli/reStructuredText/actions/workflows/main.yml) ![Vale version](https://img.shields.io/badge/vale-%3E%3D%20v3.31.0-blue.svg) ![license](https://img.shields.io/github/license/mashape/apistatus.svg)

> [!IMPORTANT]
> This package is deprecated. Its rules are now part of [Markup](https://github.com/vale-cli/Markup), which holds the markup rules for every format Vale reads. This repository gets no further changes.

The style is there as `RstLint`, so a project changes its package and the style it names:

```ini
Packages = Markup

[*.rst]
BasedOnStyles = RstLint
```

Markup rules for reStructuredText as a [Vale](https://github.com/vale-cli/vale) style: the checks [`doc8`](https://github.com/PyCQA/doc8) makes, the mistakes docutils warns about, and the conventions Sphinx projects keep.

This style is for teams that already run Vale and want their markup rules in the same pass as their prose rules.

## Getting Started

Add the package to your configuration file and run `vale sync`:

```ini
StylesPath = styles
MinAlertLevel = suggestion

Packages = reStructuredText

[*.rst]
BasedOnStyles = reStructuredText
```

## Rules

| Rule | What it asks for | From | Default |
| ---- | ---------------- | ---- | ------- |
| `LineLength` | No line past 79 characters that could have been broken | `doc8` D001 | on |
| `NoTrailingSpaces` | No space at the end of a line | `doc8` D002 | on |
| `NoHardTabs` | No tab outside a literal block | `doc8` D003 | on |
| `SingleTrailingNewline` | A newline at the end of the file | `doc8` D005 | on |
| `TitleUnderline` | An underline as long as its title, and an overline that matches it | docutils | on |
| `UndefinedReference` | A target for every `name_` the page links to | docutils | on |
| `NoDuplicateHeading` | No two sections with one title under the same parent | docutils | on |
| `DefaultRole` | Double backticks around code, not single | docutils | on |
| `CodeBlockLanguage` | A language on every `code-block` | Sphinx | on |
| `NoAltText` | `:alt:` on every image | docutils | on |
| `AdornmentStyle` | One underline character for each section level | Sphinx | off |
| `UnusedTarget` | No target that nothing on the page links to | | off |
| `NoMultipleBlanks` | One blank line, not several | | off |

`doc8`'s other two checks have no rule. D000 is a page docutils can't parse, which is the parser's to report. D004 is a carriage return, and Vale reads a file's lines without them.

A section level can't be skipped in reStructuredText: a level is whatever underline comes next. So there is no `HeadingIncrement`.

## Options

A rule is switched on or off, given a level, or set, as any Vale rule is:

```ini
reStructuredText.LineLength[max] = 100
reStructuredText.TitleUnderline[exact] = true
reStructuredText.AdornmentStyle = YES
reStructuredText.AdornmentStyle[styles] = #, *, =, -, ^, "
```

`TitleUnderline[exact]` reports an underline longer than its title as well as a shorter one. `AdornmentStyle[styles]` is the character for each level, from the page's title down.

## Fixes

`TitleUnderline`, `AdornmentStyle`, `NoTrailingSpaces`, `NoMultipleBlanks`, and `SingleTrailingNewline` carry a fix:

```console
$ vale fix --apply docs
```

## Development

Each rule keeps its cases under `tests:`. `./test.sh` runs them all with `vale test`.
