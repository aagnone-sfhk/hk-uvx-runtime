# Contributing

Thanks for your interest in contributing to the uvx buildpack!

## Development

### Testing locally

Run the test script:

```bash
./test.sh
```

This will:
1. Run the detect script
2. Run the compile script (downloads and installs uv)
3. Verify the installation
4. Test caching behavior

### Manual testing

```bash
# Create test directories
mkdir -p /tmp/test-app /tmp/cache /tmp/env

# Run detect
./bin/detect /tmp/test-app

# Run compile
./bin/compile /tmp/test-app /tmp/cache /tmp/env

# Check results
ls -la /tmp/test-app/.heroku/uv/bin/
cat /tmp/test-app/.profile.d/uvx.sh

# Test uv
/tmp/test-app/.heroku/uv/bin/uv --version
```

### Testing on Heroku

Create a test app and add this buildpack:

```bash
cd example
heroku create test-uvx-buildpack
heroku buildpacks:add file:///path/to/hk-uvx-runtime
git push heroku main
heroku run bash

# Inside the dyno:
which uvx
uvx --version
uvx ruff --version
```

## Release Process

1. Update version in `buildpack.toml`
2. Update CHANGELOG.md
3. Create a git tag
4. Push to GitHub
5. Register or update in Heroku Buildpack Registry (optional)

## Guidelines

- Keep scripts POSIX-compliant (use `#!/usr/bin/env bash`)
- Add comments for non-obvious logic
- Test on both heroku-22 and heroku-24 stacks
- Maintain backward compatibility when possible
- Follow Heroku buildpack output style conventions

