import http.server
import socketserver
import socket
import threading
import os
import json

PORT = 8080
DIRECTORY = os.path.abspath(r"C:\Users\eleon\.gemini\antigravity\scratch\calm-babbage\build\web")
SESSIONS_DIR = os.path.abspath(r"C:\Users\eleon\.gemini\antigravity\scratch\calm-babbage\sessions")


class ThreadedHTTPServer(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True


class ThreadedHTTPServerV6(ThreadedHTTPServer):
    address_family = socket.AF_INET6

    def server_bind(self):
        self.socket.setsockopt(socket.IPPROTO_IPV6, socket.IPV6_V6ONLY, 1)
        super().server_bind()


class CustomHTTPRequestHandler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)

    def do_OPTIONS(self):
        self.send_response(200, "ok")
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header("Access-Control-Allow-Headers", "Content-Type")
        self.end_headers()

    def do_GET(self):
        if self.path.startswith('/api/room/'):
            room_code = self.path.split('/')[-1].split('?')[0].upper()
            session_file = os.path.join(SESSIONS_DIR, f"{room_code}.json")

            if os.path.exists(session_file):
                with open(session_file, 'r', encoding='utf-8') as f:
                    body = f.read().encode('utf-8')
                self.send_response(200)
                self.send_header('Content-Type', 'application/json')
                self.send_header('Access-Control-Allow-Origin', '*')
                self.send_header('Content-Length', str(len(body)))
                self.end_headers()
                self.wfile.write(body)
            elif room_code == "DRGN1":
                default_state = {"roomCode": "DRGN1", "activeMapId": "overworld", "characters": {}, "tokens": [], "mapNodes": [], "revealedHandouts": {}}
                body = json.dumps(default_state).encode('utf-8')
                os.makedirs(SESSIONS_DIR, exist_ok=True)
                with open(session_file, 'w', encoding='utf-8') as f:
                    json.dump(default_state, f)
                self.send_response(200)
                self.send_header('Content-Type', 'application/json')
                self.send_header('Access-Control-Allow-Origin', '*')
                self.send_header('Content-Length', str(len(body)))
                self.end_headers()
                self.wfile.write(body)
            else:
                self.send_response(404)
                self.send_header('Access-Control-Allow-Origin', '*')
                self.end_headers()
            return

        super().do_GET()

    def do_POST(self):
        if self.path.startswith('/api/room/'):
            room_code = self.path.split('/')[-1].split('?')[0].upper()
            session_file = os.path.join(SESSIONS_DIR, f"{room_code}.json")

            content_length = int(self.headers.get('Content-Length', 0))
            post_data = self.rfile.read(content_length)

            try:
                json_data = json.loads(post_data.decode('utf-8'))
                os.makedirs(SESSIONS_DIR, exist_ok=True)
                with open(session_file, 'w', encoding='utf-8') as f:
                    json.dump(json_data, f, ensure_ascii=False, indent=2)

                body = json.dumps({"status": "ok"}).encode('utf-8')
                self.send_response(200)
                self.send_header('Content-Type', 'application/json')
                self.send_header('Access-Control-Allow-Origin', '*')
                self.send_header('Content-Length', str(len(body)))
                self.end_headers()
                self.wfile.write(body)
            except Exception as e:
                self.send_response(400)
                self.send_header('Access-Control-Allow-Origin', '*')
                self.end_headers()
                self.wfile.write(f"Error parsing JSON: {str(e)}".encode('utf-8'))
            return

        self.send_response(405)
        self.end_headers()


if __name__ == '__main__':
    print(f"Starting multi-threaded dual-stack server on port {PORT} serving {DIRECTORY}...")
    server_v4 = ThreadedHTTPServer(('0.0.0.0', PORT), CustomHTTPRequestHandler)
    try:
        server_v6 = ThreadedHTTPServerV6(('::', PORT), CustomHTTPRequestHandler)
        t_v6 = threading.Thread(target=server_v6.serve_forever, daemon=True)
        t_v6.start()
        print("IPv6 listener active on [::]:8080")
    except Exception as e:
        print(f"IPv6 listener skipped: {e}")
    print("IPv4 listener active on 0.0.0.0:8080")
    server_v4.serve_forever()
