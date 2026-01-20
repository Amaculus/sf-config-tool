SF Config Builder (Screaming Frog .seospiderconfig CLI)

Compile (Windows):
  "C:\Program Files (x86)\Screaming Frog SEO Spider\jre\bin\javac.exe" -cp "C:\Program Files (x86)\Screaming Frog SEO Spider\ScreamingFrogSEOSpider.jar;C:\Program Files (x86)\Screaming Frog SEO Spider\lib\*" -d "C:\Users\Antonio\sf-config-builder\bin" "C:\Users\Antonio\sf-config-builder\src\ConfigBuilder.java"

Run (Windows):
  "C:\Program Files (x86)\Screaming Frog SEO Spider\jre\bin\java.exe" -cp "C:\Users\Antonio\sf-config-builder\bin;C:\Program Files (x86)\Screaming Frog SEO Spider\ScreamingFrogSEOSpider.jar;C:\Program Files (x86)\Screaming Frog SEO Spider\lib\*" ConfigBuilder --inspect --config "C:\path\config.seospiderconfig"

Examples:
  ConfigBuilder --inspect --config "C:\path\config.seospiderconfig" --prefix "mCrawlConfig"
  ConfigBuilder --diff --config-a "C:\path\a.seospiderconfig" --config-b "C:\path\b.seospiderconfig"
  ConfigBuilder --build --template "C:\path\base.seospiderconfig" --output "C:\path\new.seospiderconfig" --patches "{\"mCrawlConfig.mMaxUrls\":10000}"
  ConfigBuilder --test-extraction --url "https://example.com" --selector "//h1" --selector-type XPATH --extract-mode TEXT

Notes:
- Field paths are dot-separated Java field names.
- Only allowlisted fields can be modified.
- Use a base config file from Screaming Frog to ensure fields exist.
