# Contributing

First of all, **thank you** for contributing, **you are awesome**! 🎉

This guide explains how to set up the project, what checks your change must pass, and how to submit it.

## Reporting bugs and proposing features

- Search the [existing issues](https://github.com/fre5h/transliteration-php/issues) first — it may already be reported.
- For a bug, include the PHP version, the library version, the input string, the actual output and the expected output.
- For a larger change (a new language, a new transliteration standard, a behaviour change), please open an issue to discuss it before writing code.

## Development setup

Requirements: PHP **8.1+** and [Composer](https://getcomposer.org/) v2.

```bash
git clone git@github.com:<your-username>/transliteration-php.git
cd transliteration-php
composer install
```

### Using Docker (optional)

If you don't have PHP installed locally, use the bundled Docker setup:

```bash
docker compose build
docker compose run --rm transliteration_php composer install
docker compose run --rm transliteration_php bash   # shell inside the container
```

## Quality checks

Every pull request is checked by [GitHub Actions](workflows/ci.yaml). Please run the same checks locally before pushing:

| Check | Command |
| --- | --- |
| Validate `composer.json` | `composer validate --strict --no-check-lock` |
| Code style ([PHP_CodeSniffer](https://github.com/PHPCSStandards/PHP_CodeSniffer)) | `vendor/bin/phpcs` |
| Static analysis ([PHPStan](https://phpstan.org/), level 10) | `vendor/bin/phpstan analyse -c phpstan.neon` |
| Tests ([PHPUnit](https://phpunit.de/)) | `vendor/bin/phpunit -c phpunit.xml.dist` |

Most code style issues can be fixed automatically with `vendor/bin/phpcbf`.

Tests run in CI against PHP 8.1, 8.2, 8.3 and 8.4, so don't use language features newer than PHP 8.1.

## Coding guidelines

- Follow the coding standard defined in [`phpcs.xml`](../phpcs.xml) (PSR-2 based, no line length limit).
- Declare strict types and add native type declarations for parameters, return values and properties.
- Write (or update) unit tests for every change — a bug fix should come with a test that fails without it.
- Update [`README.md`](../README.md) when you change public behaviour or add a new transliterator.

## Submitting a pull request

1. Fork the repository and create a branch from `main` (e.g. `fix/uppercase-vowels`, `feature/belarusian`).
2. Make your change, keeping it focused on a single topic.
3. Write [clear commit messages](https://cbea.ms/git-commit/): a short summary line in the imperative mood (e.g. `Fix transliteration of vowels in UPPERCASE`), followed by details if needed.
4. Make sure all [quality checks](#quality-checks) pass.
5. [Rebase](https://git-scm.com/book/en/v2/Git-Branching-Rebasing) onto the latest `main` and open a pull request describing **what** changed and **why**. Link the related issue, if any (e.g. `Closes #123`).
6. Address review feedback by pushing new commits; the pull request will be squashed on merge, so there's no need to clean up the history yourself.

## License

By contributing, you agree that your contributions will be licensed under the [MIT License](../LICENSE).

Thank you! 💙💛
