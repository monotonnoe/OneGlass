import sys, os, shutil
# usage: patch_smali.py ORIGINAL_SMALI_DIR OUT_DIR GRID_SMALI_DIR
src, dst, grid = sys.argv[1], sys.argv[2], sys.argv[3]
if os.path.exists(dst):
    shutil.rmtree(dst)
shutil.copytree(src, dst)
pkg = os.path.join(dst, 'dev', 'flexy', 'squarewidgets')
for f in os.listdir(os.path.join(grid, 'dev', 'flexy', 'squarewidgets')):
    shutil.copy(os.path.join(grid, 'dev', 'flexy', 'squarewidgets', f), os.path.join(pkg, f))

def patch_method(text, header, old, new, count=1):
    start = text.index(header)
    end = text.index('.end method', start)
    body = text[start:end]
    n = body.count(old)
    assert n == count, (header, old, n)
    return text[:start] + body.replace(old, new) + text[end:]

p = os.path.join(pkg, 'Entry.smali')
t = open(p, encoding='utf-8').read()
# 1. square(): the one icon for every page (Grid.metrics), its page's own until one is known.
t = patch_method(t, '.method private static square(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V',
                 'invoke-static {v5, v10}, Ldev/flexy/squarewidgets/Entry;->iconMetrics(Landroid/view/ViewGroup;Landroid/view/View;)[F',
                 'invoke-static {v5, v10}, Ldev/flexy/squarewidgets/Grid;->metrics(Landroid/view/ViewGroup;Landroid/view/View;)[F')
# 2. evenRows(): each child of a page is lined up by the one icon for every page
#    (Grid.child: measured from the icons seen, the child's own icon until one is known).
t = patch_method(t, '.method private static evenRows(Landroid/view/View;I)I',
                 '''    invoke-static {p0, v8, v2}, Ldev/flexy/squarewidgets/Entry;->findIcon(Landroid/view/View;FI)[F

    move-result-object v7
''',
                 '''    invoke-static {p0, v8, v2}, Ldev/flexy/squarewidgets/Entry;->findIcon(Landroid/view/View;FI)[F

    move-result-object v7

    invoke-static {p0, v7}, Ldev/flexy/squarewidgets/Grid;->child(Landroid/view/View;[F)[F

    move-result-object v7
''')
# 3. An accessor for Grid (iconMetrics is private), as javac's own access$ methods.
anchor = '.method static synthetic access$200(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V'
assert t.count(anchor) == 1
t = t.replace(anchor, '''.method static synthetic access$1200(Landroid/view/ViewGroup;Landroid/view/View;)[F
    .registers 3

    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->iconMetrics(Landroid/view/ViewGroup;Landroid/view/View;)[F

    move-result-object v0

    return-object v0
.end method

''' + anchor)
# 4. 1.31: the grid where 1.28 drew it on the S23 (screenshots: rows at 185 + 254 px each),
#    which 1.28 reached through its icon measure: FIRST_ROW 0.0964 -> 0.07906 of the height,
#    ROW_PITCH_W 0.2363 -> 0.23519 of the width.
for old, new, n in (('0x3dc56d5d    # 0.0964f', '0x3da1ea36    # 0.07906f', 1),
                    ('0x3e71f8a1    # 0.2363f', '0x3e70d5a6    # 0.23519f', 2),
                    ('.field private static final FIRST_ROW:F = 0.0964f', '.field private static final FIRST_ROW:F = 0.07906f', 1),
                    ('.field private static final ROW_PITCH_W:F = 0.2363f', '.field private static final ROW_PITCH_W:F = 0.23519f', 1)):
    assert t.count(old) == n, (old, t.count(old))
    t = t.replace(old, new)
# 5. 1.32: the grid constants read from Grid (iOS's small-icon grid for One UI's small and
#    medium icons, its large-icon one, as above, for large icons).
import re
GETTERS = {'0x3e72ca58': 'colPitch', '0x3e621965': 'dockPitch4', '0x3f6c0831': 'dockY',
           '0x3e65460b': 'dockPitch3', '0x3e172474': 'firstCol', '0x3da1ea36': 'firstRow',
           '0x3e70d5a6': 'rowPitch'}
def getter(m):
    if m.group(3) not in GETTERS:
        return m.group(0)
    return '%sinvoke-static {}, Ldev/flexy/squarewidgets/Grid;->%s()F\n\n%smove-result %s' % (
        m.group(1), GETTERS[m.group(3)], m.group(1), m.group(2))
t, n = re.subn(r'^( +)const (v\d+), (0x[0-9a-f]+)    # [0-9.]+f$', getter, t, flags=re.M)
assert t.count('Ldev/flexy/squarewidgets/Grid;->') - t.count('->child(') - t.count('->metrics(') == 9
# 6. 1.33: a widget's width from Grid.wide (iOS's widgets are 2 % wider than the icons they span).
t = patch_method(t, '.method private static square(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V',
                 '''    mul-float/2addr v3, v5

    add-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3
''',
                 '''    mul-float/2addr v3, v5

    add-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3, v13}, Ldev/flexy/squarewidgets/Grid;->wide(I[I)I

    move-result v3
''')
open(p, 'w', encoding='utf-8').write(t)
print('patched')
