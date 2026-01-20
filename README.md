# SF Config Builder

Inspect, diff, and modify Screaming Frog `.seospiderconfig` files programmatically.

Screaming Frog configs are Java serialized files. This tool uses Screaming Frog's own classes to read, modify, and write configs so they remain compatible across versions.

## What It Does

| Command | Description |
|---------|-------------|
| `--inspect` | View any config as readable JSON |
| `--diff` | Compare two configs and see what changed |
| `--build` | Create or modify configs programmatically |
| `--test-extraction` | Test XPath/CSS/Regex selectors before crawling |

## Requirements

- Screaming Frog SEO Spider installed (uses the bundled JRE and JARs)

## Quick Start

### 1. Clone the repo

```bash
git clone https://github.com/[YOUR_USERNAME]/sf-config-builder.git
cd sf-config-builder
```

### 2. Compile

Mac/Linux:
```bash
chmod +x scripts/*.sh
./scripts/build.sh
```

Windows:
```batch
scripts\build.bat
```

### 3. Use it

Inspect a config:
```bash
./scripts/run.sh --inspect --config /path/to/your.seospiderconfig
```

Diff two configs:
```bash
./scripts/run.sh --diff --config-a default.seospiderconfig --config-b modified.seospiderconfig
```

Build a new config:
```bash
./scripts/run.sh --build \
  --template default.seospiderconfig \
  --output my-crawl.seospiderconfig \
  --patches '{"mCrawlConfig.mMaxUrls": 10000, "mCrawlConfig.mRobotsTxtMode": "IGNORE"}'
```

## Commands

### `--inspect`

View config fields as JSON.

```bash
./scripts/run.sh --inspect \
  --config /path/to/config.seospiderconfig \
  --prefix "mCrawlConfig"  # Optional: filter by prefix
```

Output:
```json
{
  "configVersion": "22.2",
  "sfVersion": "22.2",
  "fields": [
    {
      "path": "mCrawlConfig.mMaxUrls",
      "type": "int",
      "value": 5000000,
      "editable": true
    },
    {
      "path": "mCrawlConfig.mRobotsTxtMode",
      "type": "enum",
      "value": "RESPECT",
      "enumOptions": ["RESPECT", "IGNORE"],
      "editable": true
    }
  ]
}
```

### `--diff`

Compare two configs.

```bash
./scripts/run.sh --diff \
  --config-a default.seospiderconfig \
  --config-b custom.seospiderconfig \
  --prefix "mCrawlConfig"  # Optional
```

Output:
```json
{
  "configVersionA": "22.2",
  "configVersionB": "22.2",
  "differences": [
    {
      "path": "mCrawlConfig.mMaxUrls",
      "valueA": 5000000,
      "valueB": 10000
    },
    {
      "path": "mCrawlConfig.mRobotsTxtMode",
      "valueA": "RESPECT",
      "valueB": "IGNORE"
    }
  ],
  "totalDifferences": 2
}
```

### `--build`

Create or modify a config.

```bash
./scripts/run.sh --build \
  --template base.seospiderconfig \
  --output new.seospiderconfig \
  --patches '{"mCrawlConfig.mMaxUrls": 10000}' \
  --dry-run  # Optional: preview without writing
```

Output:
```json
{
  "success": true,
  "outputPath": "/path/to/new.seospiderconfig",
  "changes": [
    {
      "path": "mCrawlConfig.mMaxUrls",
      "before": 5000000,
      "after": 10000
    }
  ],
  "warnings": []
}
```

### `--test-extraction`

Test a selector against a live URL.

```bash
./scripts/run.sh --test-extraction \
  --url "https://example.com/product" \
  --selector "//span[@class='price']" \
  --selector-type XPATH \
  --extract-mode TEXT
```

Output:
```json
{
  "success": true,
  "url": "https://example.com/product",
  "selector": "//span[@class='price']",
  "matches": [
    {
      "index": 0,
      "value": "$49.99"
    }
  ],
  "matchCount": 1,
  "warnings": []
}
```

Note: `--render-js` is accepted but currently uses static HTML and will include a warning.

## Editable Fields

For safety, only these fields can be modified:

Crawl settings:
- `mCrawlConfig.mMaxUrls`
- `mCrawlConfig.mMaxDepth`
- `mCrawlConfig.mMaxThreads`
- `mCrawlConfig.mRobotsTxtMode`
- `mCrawlConfig.mRespectCanonical`
- `mCrawlConfig.mRenderingMode`
- `mCrawlConfig.mCrawlDelay`

User agent:
- `mUserAgentConfig.mUserAgent`
- `mUserAgentConfig.mPreset`

Content:
- `mContentConfig.mMinContentLength`

Exclude patterns (v2):
- `mExcludeManager.mExcludePatterns`
- `mExcludeManager.mExcludeUrls`
- `mCrawlConfig.mIncludePatterns`
- `mCrawlConfig.mAllowedDomains`

Custom extraction (v3):
- `extractions`

Field availability depends on your Screaming Frog version. If a field does not exist, the tool returns a validation error.

## List Operations (v2)

For list fields like exclude patterns:

Set entire list:
```json
{
  "mExcludeManager.mExcludePatterns": [".*\\.pdf$", ".*\\?.*"]
}
```

Append to list:
```json
{
  "mExcludeManager.mExcludePatterns": {
    "op": "append",
    "values": [".*\\.pdf$"]
  }
}
```

Operations: `set`, `append`, `prepend`, `remove`, `clear`

## Custom Extraction Rules (v3)

Add extraction rules programmatically:
```json
{
  "extractions": [
    {
      "op": "add",
      "name": "Price",
      "selector": "//span[@class='price']",
      "selectorType": "XPATH",
      "extractMode": "TEXT"
    }
  ]
}
```

Operations: `add`, `remove`, `clear`

## Error Handling

All errors return JSON to stdout:
```json
{
  "success": false,
  "error": "Error message here",
  "errorType": "VALIDATION_ERROR | IO_ERROR | PARSE_ERROR | UNKNOWN",
  "details": {}
}
```

Exit codes:
- 0: Success
- 1: Validation error
- 2: IO error
- 3: Parse error
- 99: Unknown error

## Version Compatibility

The tool reads the config version from the file and the installed version from the Screaming Frog JAR manifest. It warns if they do not match.

## Support

Questions or feedback: @skippermissions on Twitter.

## License

MIT
