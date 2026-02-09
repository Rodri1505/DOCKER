from http.server import BaseHTTPRequestHandler, HTTPServer
import os, time
PORT = 8080
# Simulaciones de degradación (opcionales)
# SLOW_LOGIN_MS=3000 -> añade latencia a /login
# FAIL_LOGIN=1 -> /login devuelve 500
SLOW_LOGIN_MS = int(os.environ.get("SLOW_LOGIN_MS", "0"))
FAIL_LOGIN = os.environ.get("FAIL_LOGIN", "0") == "1"
class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path.startswith("/health"):
            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"OK\n")
            return
        if self.path.startswith("/login"):
            if SLOW_LOGIN_MS > 0:
                time.sleep(SLOW_LOGIN_MS / 1000.0)
            if FAIL_LOGIN:
                self.send_response(500)
                self.end_headers()
                self.wfile.write(b"LOGIN_FAIL\n")
                return
            self.send_response(200)
            self.end_headers()
            msg = f"LOGIN_OK from {os.uname().nodename}\n".encode()
            self.wfile.write(msg)
            return
        self.send_response(404)
        self.end_headers()
        self.wfile.write(b"Not Found\n")
    def log_message(self, fmt, *args):
        return # silencio para no ensuciar
if __name__ == "__main__":
    HTTPServer(("0.0.0.0", PORT), Handler).serve_forever()