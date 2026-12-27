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
    # StandardMessageCodec keys can be arbitrary, but we sort keys alphabetically to match Dart's Map behavior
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

# Load original
with open(r"build\web\assets\AssetManifest.bin.json", "r") as f:
    orig_base64 = f.read().strip().replace('"', '')
orig_bytes = base64.b64decode(orig_base64)

# Parse original (simple parser specifically for this structure)
# The original structure: Map of { string: List of [ Map of { "asset": string } ] }
import io

def decode_size(stream):
    b = stream.read(1)[0]
    if b < 254:
        return b
    elif b == 254:
        return int.from_bytes(stream.read(2), 'big')
    else:
        return int.from_bytes(stream.read(4), 'big')

def decode_value(stream):
    tag = stream.read(1)[0]
    if tag == 7: # String
        length = decode_size(stream)
        return stream.read(length).decode('utf-8')
    elif tag == 12: # List
        length = decode_size(stream)
        return [decode_value(stream) for _ in range(length)]
    elif tag == 13: # Map
        length = decode_size(stream)
        res = {}
        for _ in range(length):
            k = decode_value(stream)
            v = decode_value(stream)
            res[k] = v
        return res
    else:
        raise ValueError(f"Unknown tag: {tag}")

stream = io.BytesIO(orig_bytes)
parsed = decode_value(stream)

print("Parsed map size:", len(parsed))

# Encode again
encoded_bytes = encode_map(parsed)
print("Original length:", len(orig_bytes))
print("Encoded length:", len(encoded_bytes))
print("Match:", orig_bytes == encoded_bytes)
if orig_bytes != encoded_bytes:
    # Print first difference
    for i in range(min(len(orig_bytes), len(encoded_bytes))):
        if orig_bytes[i] != encoded_bytes[i]:
            print(f"Diff at index {i}: original={orig_bytes[i]:02x}, encoded={encoded_bytes[i]:02x}")
            print("Orig context:", orig_bytes[max(0, i-10):i+10])
            print("Enc context:", encoded_bytes[max(0, i-10):i+10])
            break
