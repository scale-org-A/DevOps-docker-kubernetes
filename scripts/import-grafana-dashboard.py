#!/usr/bin/env python3
import os, sys, json
try:
    from urllib.request import Request, urlopen
    from urllib.error import HTTPError
except Exception:
    print('This script requires Python 3', file=sys.stderr); raise

GRAFANA_URL = os.getenv('GRAFANA_URL')
API_KEY = os.getenv('GRAFANA_API_KEY')
FILE = sys.argv[1] if len(sys.argv) > 1 else 'k8s/observability/grafana-dashboard-pedidos.json'

if not GRAFANA_URL or not API_KEY:
    print('Error: set GRAFANA_URL and GRAFANA_API_KEY environment variables', file=sys.stderr)
    sys.exit(2)

if not os.path.isfile(FILE):
    print(f'Error: dashboard file not found: {FILE}', file=sys.stderr)
    sys.exit(2)

with open(FILE, 'r', encoding='utf-8') as f:
    dashboard = json.load(f)

payload = { 'dashboard': dashboard, 'overwrite': True }
body = json.dumps(payload).encode('utf-8')
url = GRAFANA_URL.rstrip('/') + '/api/dashboards/db'
req = Request(url, data=body, headers={
    'Content-Type': 'application/json',
    'Authorization': f'Bearer {API_KEY}'
}, method='POST')

try:
    with urlopen(req) as resp:
        print('Status:', resp.status)
        print(resp.read().decode())
except HTTPError as e:
    print('HTTP Error:', e.code, e.read().decode(), file=sys.stderr)
    sys.exit(1)
except Exception as e:
    print('Error:', e, file=sys.stderr)
    sys.exit(1)
