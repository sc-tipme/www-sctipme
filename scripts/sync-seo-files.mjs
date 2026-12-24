import { readFile, writeFile } from "node:fs/promises";
import { fileURLToPath } from "node:url";

import astroConfig from "../astro.config.mjs";

const rootDir = fileURLToPath(new URL("../", import.meta.url));
const robotsPath = fileURLToPath(new URL("../public/robots.txt", import.meta.url));

if (!astroConfig.site) {
  throw new Error("astro.config.mjs must define a site URL.");
}

const siteUrl = new URL(astroConfig.site);
const robotsContent = `User-agent: *\nAllow: /\n\nSitemap: ${siteUrl.origin}/sitemap-index.xml\n`;
const checkOnly = process.argv.includes("--check");

let currentContent = "";

try {
  currentContent = await readFile(robotsPath, "utf8");
} catch {
  currentContent = "";
}

if (currentContent !== robotsContent) {
  if (checkOnly) {
    console.error("robots.txt is out of date. Run: npm run sync:seo");
    process.exit(1);
  }

  await writeFile(robotsPath, robotsContent, "utf8");
  console.log(`Updated ${robotsPath.replace(rootDir, "")}`);
} else {
  console.log("robots.txt already up to date.");
}
