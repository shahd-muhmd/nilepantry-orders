# NilePantry orders

**Live page:** https://shahd-muhmd.github.io/nilepantry-orders/web/order-status/

| Folder | What it holds |
|---|---|
| `web/order-status/` | Static order-status page (HTML and CSS) |
| `postman/` | Postman collection for the stand-in REST API |
| `network/` | Landscape diagram, curl outputs, Wireshark captures |
| `scripts/` | Script that runs and saves the curl calls |
| `docs/` | Landscape report (PDF) |

## How to run

- Page: open `web/order-status/index.html` in a browser.
- curl outputs: `bash scripts/run-curl.sh` from the repository root.
- API tests: import the collection in Postman and run it with the Collection Runner.
