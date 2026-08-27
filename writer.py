
import os
base = r'C:\Users\LENOVO\.gemini\antigravity\scratch\nexora'
def write(path, content):
    p = os.path.join(base, path)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, 'w', encoding='utf-8') as f:
        f.write(content.strip() + '\n')
    print('Created:', path)
