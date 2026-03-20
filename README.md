# Kenya Travel Decision Support System (KBS)

## Overview
A web-based Decision Support System using Prolog (SWI-Prolog) to recommend travel destinations in Kenya based on:
- Budget
- Interests
- Available time

## Features
- Knowledge-based reasoning (not hardcoded decisions)
- Rule-based inference using Prolog
- Simple web interface (Flask)
- Explanation of recommendations

## Requirements
- Python 3.x
- SWI-Prolog
- pyswip
- Flask

## Installation
```bash
python3 -m venv venv
source venv/bin/activate
pip install flask pyswip
sudo apt install swi-prolog
```

## Run
```bash
python app.py
```

Visit: http://127.0.0.1:5000
