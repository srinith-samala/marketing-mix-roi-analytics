import pandas as pd
import numpy as np
import random
from datetime import datetime, timedelta

random.seed(42)
np.random.seed(42)

n = 50000
channels = ['Paid Search', 'Email', 'Organic', 'Social Media', 'Referral']
channel_weights = [0.30, 0.20, 0.25, 0.15, 0.10]

# Channel cost per click (realistic)
cpc = {'Paid Search': 2.5, 'Email': 0.3, 'Organic': 0,
       'Social Media': 1.2, 'Referral': 0.8}

# Conversion rates by channel (the insight you'll find)
conv_rates = {'Paid Search': 0.032, 'Email': 0.071, 'Organic': 0.055,
              'Social Media': 0.018, 'Referral': 0.062}

start = datetime(2023, 1, 1)
rows = []
for i in range(1, n+1):
    channel = np.random.choice(channels, p=channel_weights)
    date = start + timedelta(days=random.randint(0, 364))
    converted = 1 if random.random() < conv_rates[channel] else 0
    order_value = round(np.random.lognormal(4.2, 0.6), 2) if converted else 0
    cost = round(cpc[channel] * random.uniform(0.8, 1.2), 2)
    rows.append([i, date.strftime('%Y-%m-%d'), channel,
                 converted, order_value, cost,
                 random.randint(18, 65),
                 random.choice(['New', 'Returning'])])

df = pd.DataFrame(rows, columns=[
    'session_id','date','channel','converted',
    'order_value','session_cost','user_age','user_type'])
df.to_csv('marketing_data.csv', index=False)
print(df.head())