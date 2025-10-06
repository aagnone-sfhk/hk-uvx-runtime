# Heroku Buildpack: uvx

This buildpack installs [uv](https://github.com/astral-sh/uv) (which includes `uvx`) and makes it available at runtime on Heroku.

## What is uvx?

`uvx` is a tool for running Python applications in isolated environments. It's part of the `uv` package, which is an extremely fast Python package installer and resolver written in Rust.

## Usage

### Using this buildpack

Add this buildpack to your Heroku app:

```bash
heroku buildpacks:add https://github.com/YOUR_USERNAME/hk-uvx-runtime
```

Or specify it in your `app.json`:

```json
{
  "buildpacks": [
    {
      "url": "https://github.com/YOUR_USERNAME/hk-uvx-runtime"
    }
  ]
}
```

### Using uvx at runtime

Once deployed, `uvx` will be available in your dyno's PATH:

```bash
# Run a Python package directly
uvx ruff check .

# Run a specific version
uvx ruff@0.1.0 check .

# Run from a Git repository
uvx --from git+https://github.com/user/repo package-name
```

### Combining with other buildpacks

This buildpack works well with other buildpacks. For example, to use it with Python:

```bash
heroku buildpacks:add heroku/python
heroku buildpacks:add https://github.com/YOUR_USERNAME/hk-uvx-runtime
```

## How it works

1. **Detection**: The buildpack always detects successfully (returns exit code 0)
2. **Compilation**: Downloads and installs `uv` (which includes `uvx`) to `.heroku/uv/`
3. **Runtime**: Adds `uvx` to PATH via a `.profile.d/uvx.sh` script
4. **Caching**: Caches the `uv` installation between builds for faster subsequent deploys

## Features

- ✅ Installs the latest version of uv/uvx
- ✅ Caches installation for faster builds
- ✅ Makes `uvx` available at runtime
- ✅ Compatible with all Heroku stacks (heroku-22, heroku-24)
- ✅ Works alongside other buildpacks

## Requirements

- Heroku stack: heroku-22 or heroku-24
- No app-specific requirements (buildpack always applies)

## Development

To test this buildpack locally:

```bash
# Set up test environment
mkdir -p /tmp/test-app
cd /tmp/test-app

# Run buildpack
/path/to/buildpack/bin/detect /tmp/test-app
/path/to/buildpack/bin/compile /tmp/test-app /tmp/cache /tmp/env
```

## License

MIT

