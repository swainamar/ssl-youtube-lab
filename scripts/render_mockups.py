#!/usr/bin/env python3
"""Render all simulated UI HTML screens and timeline graphics to crisp 1920x1080 PNGs using Playwright."""
from pathlib import Path

MOCKUPS = [
    ("episodes/ep01-47-day-deadline/47-day-deadline-timeline.html", "rendered_screens/ep01-timeline.png"),
    ("episodes/ep07-godaddy-linux-automation/simulated-godaddy-ui.html", "rendered_screens/ep07-godaddy-ui.png"),
    ("episodes/ep08-sectigo-eab-rhel-nginx/simulated-sectigo-ui.html", "rendered_screens/ep08-sectigo-ui.png"),
    ("episodes/ep10-boomi-ssl-automation/simulated-boomi-ui.html", "rendered_screens/ep10-boomi-ui.png"),
]


def main() -> None:
    try:
        from playwright.sync_api import sync_playwright
    except ImportError:
        print("Install Playwright first: pip install playwright && playwright install chromium")
        return

    root = Path(__file__).resolve().parent.parent
    (root / "rendered_screens").mkdir(exist_ok=True)

    with sync_playwright() as p:
        browser = p.chromium.launch()
        page = browser.new_page(viewport={"width": 1920, "height": 1080})
        for src, dst in MOCKUPS:
            src_path = root / src
            dst_path = root / dst
            page.goto(src_path.as_uri())
            page.screenshot(path=str(dst_path), full_page=False)
            print(f"Rendered {dst_path}")
        browser.close()


if __name__ == "__main__":
    main()
