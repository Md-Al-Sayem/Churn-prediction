# ============================================================================
# Heroku Procfile
# ============================================================================
#
# This file tells Heroku how to run your application.
#
# LEARNING POINT - Heroku Deployment:
# ------------------------------------
# Heroku is a Platform-as-a-Service (PaaS) that simplifies deployment:
# 1. Push code to Heroku git repository
# 2. Heroku automatically detects language (Python)
# 3. Installs dependencies from requirements.txt
# 4. Runs the command specified in Procfile
#
# Format: <process-type>: <command>
#
# Process Types:
# - web: Handles HTTP traffic (must be named "web" for Heroku)
# - worker: Background jobs
# - clock: Scheduled tasks
#
# ============================================================================

# Web process (serves HTTP requests)
# Gunicorn is a production-ready WSGI server for Python web apps
# src.app:app means: module src.app, variable app
web: gunicorn src.app:app

# ============================================================================
# ALTERNATIVE CONFIGURATIONS:
# ============================================================================

# With specific number of workers (auto-detects otherwise):
# web: gunicorn -w 4 src.app:app

# With specific worker class (for async support):
# web: gunicorn -k gevent -w 4 src.app:app

# With timeout (if model loading is slow):
# web: gunicorn --timeout 120 src.app:app

# ============================================================================
# DEPLOYMENT STEPS:
# ============================================================================
#
# 1. Install Heroku CLI:
#    https://devcenter.heroku.com/articles/heroku-cli
#
# 2. Login to Heroku:
#    heroku login
#
# 3. Create Heroku app:
#    heroku create your-churn-predictor
#
# 4. Add requirements:
#    - requirements.txt (already have)
#    - runtime.txt (specify Python version)
#    - Procfile (this file)
#
# 5. Initialize git (if not already):
#    git init
#    git add .
#    git commit -m "Initial commit"
#
# 6. Add Heroku remote:
#    heroku git:remote -a your-churn-predictor
#
# 7. Deploy:
#    git push heroku main
#
# 8. Open app:
#    heroku open
#
# 9. View logs:
#    heroku logs --tail
#
# 10. Scale dynos (if needed):
#     heroku ps:scale web=1
#
# ============================================================================
# IMPORTANT NOTES:
# ============================================================================
#
# 1. Dataset: Upload telco_churn.csv to Heroku or use cloud storage
#    heroku run python src/train.py  # Train on Heroku
#
# 2. Pre-trained model: Commit trained model files or train on deployment
#
# 3. Environment variables:
#    heroku config:set FLASK_ENV=production
#
# 4. Free tier limitations:
#    - Sleeps after 30 min inactivity
#    - 550 dyno hours/month
#    - Consider paid tier for production
#
# ============================================================================
