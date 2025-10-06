# Quick Start Guide

## Test the buildpack locally

```bash
./test.sh
```

This validates that the buildpack works correctly.

## Deploy to Heroku

### Option 1: Use as the only buildpack

```bash
# Create your app
heroku create my-app

# Add this buildpack
heroku buildpacks:set https://github.com/YOUR_USERNAME/hk-uvx-runtime

# Deploy
git push heroku main
```

### Option 2: Combine with Python buildpack

```bash
# Add Python buildpack first (for requirements.txt)
heroku buildpacks:add heroku/python

# Add this buildpack second (for uvx)
heroku buildpacks:add https://github.com/YOUR_USERNAME/hk-uvx-runtime

# Deploy
git push heroku main
```

### Option 3: Deploy the example

```bash
cd example

# Create app
heroku create my-uvx-demo

# Add buildpack
heroku buildpacks:add https://github.com/YOUR_USERNAME/hk-uvx-runtime

# Initialize git if needed
git init
git add .
git commit -m "Initial commit"

# Deploy
git push heroku main

# Open
heroku open
```

## Using uvx in your Procfile

### Run a package directly
```
web: uvx --from fastapi fastapi dev app.py --host 0.0.0.0 --port $PORT
```

### Run a specific version
```
web: uvx --from 'ruff==0.1.0' ruff check .
```

### Run multiple commands
```
worker: uvx --from celery celery -A tasks worker --loglevel=info
```

## Testing uvx in a running dyno

```bash
heroku run bash
> which uvx
/app/.heroku/uv/uvx
> uvx --version
uv 0.8.23
> uvx ruff --version
ruff 0.9.1
```

## Troubleshooting

### uvx not found
Check that `.profile.d/uvx.sh` was created:
```bash
heroku run cat .profile.d/uvx.sh
```

### Slow builds
The first build downloads uv (~10MB). Subsequent builds use the cache and are much faster.

### Clear the cache
```bash
heroku plugins:install heroku-builds
heroku builds:cache:purge
```

