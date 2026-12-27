import base64

with open(r"build\web\assets\AssetManifest.bin.json", "r") as f:
    content = f.read().strip()
    # Strip quotes if any
    if content.startswith('"') and content.endswith('"'):
        content = content[1:-1]

data = base64.b64decode(content)
print(f"Total bytes: {len(data)}")
print(data[:200])
# Let's write the binary data to a file to inspect
with open(r"scratch\manifest_decoded.bin", "wb") as out:
    out.write(data)
