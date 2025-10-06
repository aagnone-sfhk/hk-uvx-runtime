# Example: FastAPI with uvx

This example shows how to run a FastAPI application using `uvx` on Heroku without any `requirements.txt` or virtual environment setup.

## How it works

The `Procfile` uses `uvx` to run FastAPI directly:

```
web: uvx --from 'fastapi[standard]' fastapi dev app.py --host 0.0.0.0 --port $PORT
```

This command:
1. Uses `uvx` to create an isolated environment
2. Installs `fastapi[standard]` (includes uvicorn)
3. Runs the FastAPI development server
4. Binds to the Heroku-assigned PORT

## Deploying

```bash
# Create a new Heroku app
heroku create my-uvx-app

# Add the uvx buildpack
heroku buildpacks:add https://github.com/YOUR_USERNAME/hk-uvx-runtime

# Deploy
git push heroku main

# Open in browser
heroku open
```

## Benefits

- No `requirements.txt` needed
- No virtual environment management
- Isolated dependencies per process
- Fast cold starts
- Easy to update dependencies (just change the Procfile)

## Try it locally

```bash
# Install uv/uvx if you haven't already
curl -LsSf https://astral.sh/uv/install.sh | sh

# Run the app
PORT=8000 uvx --from 'fastapi[standard]' fastapi dev app.py --host 0.0.0.0 --port $PORT
```

Visit http://localhost:8000 in your browser.

