#Requires -Version 7.0
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$baseUrl = [uri]'https://on-aroll.github.io/airport-reviews/'
$pages = Get-Content -LiteralPath (Join-Path $root 'site-pages.json') -Raw -Encoding utf8 | ConvertFrom-Json
$pageBySource = @{}
foreach ($page in $pages) {
    $sourcePath = [IO.Path]::GetFullPath((Join-Path $root $page.source))
    if (-not (Test-Path -LiteralPath $sourcePath -PathType Leaf)) {
        throw "Missing source $($page.source)"
    }
    $pageBySource[$sourcePath] = $page
}

foreach ($page in $pages) {
    $sourcePath = [IO.Path]::GetFullPath((Join-Path $root $page.source))
    $markdown = Get-Content -LiteralPath $sourcePath -Raw -Encoding utf8
    $titleMatch = [regex]::Match($markdown, '(?m)^# (.+)\r?$')
    if (-not $titleMatch.Success) {
        throw "Missing title $($page.source)"
    }
    $title = [Net.WebUtility]::HtmlEncode($titleMatch.Groups[1].Value.Trim())
    $description = [Net.WebUtility]::HtmlEncode($page.description)
    $canonical = [uri]::new($baseUrl, $page.path).AbsoluteUri
    $content = (ConvertFrom-Markdown -InputObject $markdown).Html

    # Keep local article links usable on every static page, including nested URLs.
    $content = [regex]::Replace($content, 'href="([^"\r\n]+)"', [Text.RegularExpressions.MatchEvaluator]{
        param($match)
        $href = [Net.WebUtility]::HtmlDecode($match.Groups[1].Value)
        if ($href -match '^[a-zA-Z][a-zA-Z0-9+.-]*:|^#|^/') {
            return $match.Value
        }
        $parts = $href -split '#', 2
        $targetPath = [IO.Path]::GetFullPath((Join-Path (Split-Path -Parent $sourcePath) ([uri]::UnescapeDataString($parts[0]))))
        $targetPage = $pageBySource[$targetPath]
        if ($targetPage) {
            $url = [uri]::new($baseUrl, $targetPage.path).AbsoluteUri
        } else {
            $relative = [IO.Path]::GetRelativePath($root, $targetPath).Replace('\', '/')
            if ($relative.StartsWith('../')) {
                throw "Local link escapes site root in $($page.source)"
            }
            $url = [uri]::new($baseUrl, $relative).AbsoluteUri
        }
        if ($parts.Count -eq 2) {
            $url += '#' + $parts[1]
        }
        return 'href="' + [Net.WebUtility]::HtmlEncode($url) + '"'
    })
    $content = $content.Replace('<table>', '<div class="table-scroll"><table>').Replace('</table>', '</table></div>')

    if ($page.path -eq '') {
        $siteHomepagePath = Join-Path $root 'index.html'
        $template = Get-Content -LiteralPath $siteHomepagePath -Raw -Encoding utf8
        $marker = '(?s)<!-- STATIC_HOME_START -->.*?<!-- STATIC_HOME_END -->'
        if (-not [regex]::IsMatch($template, $marker)) {
            throw 'Missing static homepage markers in index.html'
        }
        $fallback = "<!-- STATIC_HOME_START -->`n<main class=`"markdown-section`">`n$content`n</main>`n<!-- STATIC_HOME_END -->"
        $template = [regex]::Replace($template, $marker, [Text.RegularExpressions.MatchEvaluator]{ param($match) $fallback })
        [IO.File]::WriteAllText($siteHomepagePath, $template.Replace("`r`n", "`n"), [Text.UTF8Encoding]::new($false))
        continue
    }

    $structured = [ordered]@{
        '@context' = 'https://schema.org'
        '@type' = 'Article'
        headline = $titleMatch.Groups[1].Value.Trim()
        description = $page.description
        inLanguage = 'zh-CN'
        dateModified = $page.modified
        mainEntityOfPage = $canonical
        author = @{ '@type' = 'Person'; name = 'On-aroll' }
    } | ConvertTo-Json -Depth 4 -Compress
    $sourceUrl = 'https://github.com/On-aroll/airport-reviews/blob/main/' + (($page.source.Split('/') | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/')
    $html = @"
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$title · On-aroll</title>
<meta name="description" content="$description">
<link rel="canonical" href="$canonical">
<meta property="og:type" content="article">
<meta property="og:title" content="$title">
<meta property="og:description" content="$description">
<meta property="og:url" content="$canonical">
<meta name="twitter:card" content="summary">
<meta name="twitter:title" content="$title">
<meta name="twitter:description" content="$description">
<link rel="stylesheet" href="$($baseUrl.AbsolutePath)assets/reviews.css">
<link rel="stylesheet" href="$($baseUrl.AbsolutePath)assets/official-links.css?v=20261209">
<script type="application/ld+json">$structured</script>
</head>
<body>
<nav aria-label="站点导航"><a href="$baseUrl">合集首页</a><a href="$($baseUrl)gemini/">Gemini 通过性专题</a><a href="$($baseUrl)reviews/overview/">系列总览</a><a href="$sourceUrl">GitHub 原文</a></nav>
<main>$content</main>
<footer>资料会随节点、账号和服务规则变化，测试日期及通过范围见正文。</footer>
</body>
</html>
"@
    $destination = Join-Path $root ($page.path + 'index.html')
    [IO.Directory]::CreateDirectory((Split-Path -Parent $destination)) | Out-Null
    [IO.File]::WriteAllText($destination, $html.Replace("`r`n", "`n"), [Text.UTF8Encoding]::new($false))
}

$entries = foreach ($page in $pages) {
    $url = [Net.WebUtility]::HtmlEncode([uri]::new($baseUrl, $page.path).AbsoluteUri)
    "  <url><loc>$url</loc><lastmod>$($page.modified)</lastmod></url>"
}
$sitemap = "<?xml version=`"1.0`" encoding=`"UTF-8`"?>`n<urlset xmlns=`"http://www.sitemaps.org/schemas/sitemap/0.9`">`n" + ($entries -join "`n") + "`n</urlset>`n"
[IO.File]::WriteAllText((Join-Path $root 'sitemap.xml'), $sitemap, [Text.UTF8Encoding]::new($false))
Write-Output "Built $($pages.Count) searchable pages and sitemap.xml."
