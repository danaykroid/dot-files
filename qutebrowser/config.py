config.load_autoconfig()
c = c  # pyright: ignore [reportUndefinedVariable]
config = config  # pyright: ignore [reportUndefinedVariable]
gpg_key = "<YOUR-GPG-KEY-HERE>"

# Font family
c.zoom.default = "100%"
c.fonts.default_size = "10pt"
c.content.blocking.enabled = True
c.content.javascript.enabled = True
c.fonts.web.family.fixed = "IBM Plex Mono"
c.fonts.web.family.sans_serif = "IBM Plex Mono"
c.fonts.web.family.serif = "IBM Plex Mono"
c.fonts.web.family.standard = "IBM Plex Mono"

# Main configurations
c.url.start_pages = ["https://spyware.neocities.org/articles/qutebrowser_ru"]
c.url.default_page = "https://spyware.neocities.org/articles/qutebrowser_ru"

config.set("content.javascript.clipboard", "access")
config.set("colors.webpage.preferred_color_scheme", "dark")
config.set('input.mode_override', 'passthrough', '*://leetcode.com/*')

c.url.searchengines = {
    "DEFAULT": "https://www.duckduckgo.com/?q={}",
    "!g": "https://www.google.com/search?q={}",
    "!ddg": "https://noai.duckduckgo.com/?q={}",
    "!aw": "https://wiki.archlinux.org/?search={}",
    "!w": "https://wikipedia.org/?search={}",
    "!gh": "https://github.com/search?o=desc&q={}&s=stars",
    "!yt": "https://www.youtube.com/results?search_query={}",
}

# Privacy
config.set("content.geolocation", False)
config.bind(
    "<Ctrl-Shift-p>",
    f"spawn --userscript qute-keepassxc --key {gpg_key}",
    mode="insert",
)
config.bind(
    "pw",
    f"spawn --userscript qute-keepassxc --key {gpg_key}",
    mode="normal",
)

# Shortcuts
config.unbind("b")
config.bind("ba", "bookmark-add")
config.bind("bd", "bookmark-del")
config.bind("bl", "bookmark-list")
config.bind("brr", "bookmark-reload")
config.bind("F", "fullscreen")
config.bind("K", "tab-next")
config.bind("J", "tab-prev")
config.bind("gk", "tab-move +")
config.bind("gj", "tab-move -")
config.bind("<ctrl-w>", "tab-close")
config.bind("j", "scroll down", mode="normal")
config.bind("k", "scroll up", mode="normal")

# Custom css
# selected tabs
c.colors.tabs.selected.even.bg = "white"
c.colors.tabs.selected.even.fg = "black"
c.colors.tabs.selected.odd.bg = "white"
c.colors.tabs.selected.odd.fg = "black"

# unselected tabs
c.colors.tabs.even.bg = "grey"
c.colors.tabs.even.fg = "black"
c.colors.tabs.odd.bg = "grey"
c.colors.tabs.odd.fg = "black"

# Custom style sheet
# c.content.blocking.method = "adblock"
# c.content.blocking.adblock.lists = [
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/legacy.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2020.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2021.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2022.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2023.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/filters-2024.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/badware.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/privacy.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/badlists.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances-cookies.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/annoyances-others.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/badlists.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/quick-fixes.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/resource-abuse.txt",
#     "https://github.com/uBlockOrigin/uAssets/raw/master/filters/unbreak.txt",
# ]
