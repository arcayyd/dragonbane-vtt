import os
import base64

def encode_size(length):
    if length < 254:
        return bytes([length])
    elif length < 65536:
        return b'\xfe' + length.to_bytes(2, 'big')
    else:
        return b'\xff' + length.to_bytes(4, 'big')

def encode_string(s):
    encoded = s.encode('utf-8')
    return b'\x07' + encode_size(len(encoded)) + encoded

def encode_list(lst):
    res = b'\x0c' + encode_size(len(lst))
    for item in lst:
        res += encode_map(item)
    return res

def encode_map(m):
    res = b'\r' + encode_size(len(m))
    for k in sorted(m.keys()):
        v = m[k]
        res += encode_string(k)
        if isinstance(v, str):
            res += encode_string(v)
        elif isinstance(v, list):
            res += encode_list(v)
        elif isinstance(v, dict):
            res += encode_map(v)
    return res

# 1. Parse pubspec.yaml assets section manually without yaml package
assets = []
in_assets_section = False
with open("pubspec.yaml", "r", encoding="utf-8") as f:
    for line in f:
        stripped = line.strip()
        if not stripped or stripped.startswith("#"):
            continue
        if stripped == "assets:":
            in_assets_section = True
            continue
        if in_assets_section:
            # If we hit another non-indented key or key with colon, check if we're exiting assets section
            # Since pubspec.yaml assets are indented, they start with "-"
            if stripped.startswith("-"):
                asset_path = stripped[1:].strip()
                # strip potential quotes
                if asset_path.startswith('"') and asset_path.endswith('"'):
                    asset_path = asset_path[1:-1]
                elif asset_path.startswith("'") and asset_path.endswith("'"):
                    asset_path = asset_path[1:-1]
                assets.append(asset_path)
            elif not line.startswith(" ") and not line.startswith("\t"):
                # We left the flutter section/assets section
                in_assets_section = False

print(f"Loaded {len(assets)} assets from pubspec.yaml")

# 2. Build the manifest dictionary
manifest = {}
for asset in assets:
    manifest[asset] = [{"asset": asset}]

# 3. Encode the manifest
encoded_bytes = encode_map(manifest)
print(f"Encoded manifest length: {len(encoded_bytes)} bytes")

# 4. Write to build/web/assets/AssetManifest.bin
bin_path = r"build\web\assets\AssetManifest.bin"
os.makedirs(os.path.dirname(bin_path), exist_ok=True)
with open(bin_path, "wb") as f:
    f.write(encoded_bytes)
print(f"Wrote {bin_path}")

# 5. Write to build/web/assets/AssetManifest.bin.json (wrapped in double quotes)
json_path = r"build\web\assets\AssetManifest.bin.json"
base64_encoded = base64.b64encode(encoded_bytes).decode("ascii")
with open(json_path, "w", encoding="ascii") as f:
    f.write(f'"{base64_encoded}"')
print(f"Wrote {json_path}")
