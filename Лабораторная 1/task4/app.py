from http.server import HTTPServer, BaseHTTPRequestHandler
import json
from datetime import datetime


class SimpleHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-type", "application/json")
        self.end_headers()
        response = {
            "message": "Hello from Docker!",
            "timestamp": datetime.now().isoformat(),
            "path": self.path,
        }
        self.wfile.write(json.dumps(response).encode())
if __name__ == "__main__":
    server = HTTPServer(("0.0.0.0", 8000), SimpleHandler)
    print("Server running on port 8000...")
    server.serve_forever()
