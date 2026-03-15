# SwagLabs BDD Test Automation

Robot Framework test automation for [SwagLabs](https://www.saucedemo.com) using Browser Library (Playwright).

## Prerequisites

- Python 3.9+
- Node.js 18+

## Setup

```bash
pip install -r requirements.txt
rfbrowser init
```

## Run tests

Headed (browser visible):

```bash
robot --outputdir results tests/
```

Headless (CI/CD):

```bash
robot --outputdir results --variable HEADLESS:True tests/
```

## Reports

After a run, open in your browser:

- `results/report.html` — pass/fail summary
- `results/log.html` — detailed step-by-step log

## Project structure

```
├── tests/                        # Test cases (BDD scenarios)
├── resources/
│   ├── elements/                 # Locators and config variables
│   ├── pages/                    # Page object keywords
│   └── swag_bdd_keywords.robot   # Given/When/Then BDD keywords
├── results/                      # Test output (gitignored)
├── requirements.txt
└── .gitignore
```
