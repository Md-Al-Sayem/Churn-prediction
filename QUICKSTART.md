# Quick Start Guide

## ⚡ Get Started in 5 Minutes

### Prerequisites
- Python 3.11+
- pip
- 500MB free disk space

### Step 1: Setup (2 minutes)

```bash
# Clone and enter directory
cd CHURN_MACHINERIES

# Run setup script (macOS/Linux)
bash setup.sh

# Or manually:
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### Step 2: Get Dataset (1 minute)

Option A: Download from Kaggle
1. Go to https://www.kaggle.com/datasets/blastchar/telco-customer-churn
2. Download `WA_Fn-UseC_-Telco-Customer-Churn.csv`
3. Rename to `telco_churn.csv`
4. Move to `data/` directory

Option B: Use sample data (if included)
```bash
# Verify data exists
ls data/telco_churn.csv
```

### Step 3: Train Model (1 minute)

```bash
python src/train.py
```

**Expected output:**
```
Training set: 5634 samples
Test set: 1409 samples
Accuracy: 0.85
F1 Score: 0.82
✓ Model saved successfully
```

### Step 4: Run Application (1 minute)

```bash
python src/app.py
```

Open browser: http://localhost:5000

### Step 5: Make Prediction (30 seconds)

1. Fill the form with customer information
2. Click "Predict Churn"
3. View results and recommendations

## 🎯 Example Test Data

Use this for quick testing:

**High-Risk Customer:**
- Gender: Female
- Senior Citizen: No
- Partner: No
- Dependents: No
- Tenure: 3 months
- Phone Service: Yes
- Internet Service: Fiber optic
- Contract: Month-to-month
- Payment Method: Electronic check
- Monthly Charges: $85
- Total Charges: $255

**Expected Result:** ~70-80% churn probability

**Low-Risk Customer:**
- Gender: Male
- Senior Citizen: No
- Partner: Yes
- Dependents: Yes
- Tenure: 50 months
- Phone Service: Yes
- Internet Service: DSL
- Contract: Two year
- Payment Method: Bank transfer (automatic)
- Monthly Charges: $50
- Total Charges: $2500

**Expected Result:** ~10-20% churn probability

## 🐛 Troubleshooting

**Problem: Model file not found**
```bash
# Solution: Train the model first
python src/train.py
```

**Problem: Dataset not found**
```bash
# Solution: Download and place in data/ directory
ls data/  # Should show telco_churn.csv
```

**Problem: Port already in use**
```bash
# Solution: Change port in src/config.py
# Or kill process on port 5000
lsof -ti:5000 | xargs kill -9
```

**Problem: Package import errors**
```bash
# Solution: Reinstall dependencies
pip install --upgrade -r requirements.txt
```

## 📱 API Quick Test

### Test with curl

```bash
# Health check
curl http://localhost:5000/health

# Make prediction
curl -X POST http://localhost:5000/predict \
  -H "Content-Type: application/json" \
  -d '{
    "gender": "Female",
    "SeniorCitizen": 0,
    "Partner": "No",
    "Dependents": "No",
    "tenure": 3,
    "PhoneService": "Yes",
    "MultipleLines": "No",
    "InternetService": "Fiber optic",
    "OnlineSecurity": "No",
    "OnlineBackup": "No",
    "DeviceProtection": "No",
    "TechSupport": "No",
    "StreamingTV": "No",
    "StreamingMovies": "No",
    "Contract": "Month-to-month",
    "PaperlessBilling": "Yes",
    "PaymentMethod": "Electronic check",
    "MonthlyCharges": 85.0,
    "TotalCharges": 255.0
  }'
```

### Test with Python

```python
import requests

response = requests.post('http://localhost:5000/predict', json={
    'gender': 'Female',
    'SeniorCitizen': 0,
    # ... other fields
})

print(response.json())
```

## 🚀 Next Steps

- ✅ Explore the code in `src/` directory
- ✅ Read detailed documentation in README.md
- ✅ Modify hyperparameters in `src/config.py`
- ✅ Try different ML algorithms in `src/train.py`
- ✅ Customize UI in `templates/` and `static/`
- ✅ Deploy to Heroku following Deployment Guide

## 📖 Learn More

- [Full Documentation](README.md)
- [API Documentation](README.md#api-documentation)
- [Deployment Guide](README.md#deployment)
- [Interview Guide](README.md#interview-guide)

---

**Need help?** Check the main README.md or open an issue.
