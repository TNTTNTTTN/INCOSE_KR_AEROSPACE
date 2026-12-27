#!/usr/bin/env python3
"""모델 디렉터리 규격 검사. 표준 라이브러리만 쓴다.

사용: python tools/check_model.py
문법과 나머지 이름 참조는 SysML v2 검증기로 따로 확인한다 (docs/guide/validation.md 참고).
"""
import collections
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent / "model"
LAYERS = ["common", "operational", "system", "requirements", "trace", "views"]
LIBRARY = {"ScalarValues", "Views", "StandardViewDefinitions", "RequirementDerivation", "SysML"}
RELATION = re.compile(r"^\s*(allocate|satisfy|dependency|#derivation)\b", re.M)
DEFINITION = re.compile(
    r"^\s*(part|item|action|requirement|connection|port|interface|attribute|enum|concern|metadata)\b", re.M)
errors = []


def expected_package(rel):
    stem = rel.stem
    if rel.parts[0] == "views":
        return "View_" + stem
    if rel.parts[:2] == ("operational", "behavior"):
        return "OA_" + stem
    if rel.parts[:2] == ("requirements", "activity_moe"):
        return "MOE_" + stem
    return stem


files, layer_of = {}, {}
for f in sorted(ROOT.rglob("*.sysml")):
    rel = f.relative_to(ROOT)
    raw = f.read_text(encoding="utf-8")
    code = re.sub(r"/\*.*?\*/", "", raw, flags=re.S)
    code = re.sub(r"//[^\n]*", "", code)
    files[rel] = (raw, code)
    if rel.parts[0] not in LAYERS:
        errors.append(f"{rel}: 정해진 폴더가 아니다")
        continue
    packages = re.findall(r"^package\s+'?([^'\s{]+)'?", code, re.M)
    if packages != [expected_package(rel)]:
        errors.append(f"{rel}: 패키지는 {expected_package(rel)} 하나여야 한다 (현재 {packages})")
    for p in packages:
        if p in layer_of:
            errors.append(f"{rel}: 패키지 이름 {p} 가 겹친다")
        layer_of[p] = rel.parts[0]

short_names = collections.defaultdict(list)
for rel, (raw, code) in files.items():
    layer = rel.parts[0]
    if layer not in LAYERS:
        continue
    for p in set(re.findall(r"\b([A-Za-z_]\w*)::", code)):
        if p in LIBRARY or p not in layer_of:
            continue
        if LAYERS.index(layer_of[p]) > LAYERS.index(layer):
            errors.append(f"{rel}: 위층 {layer_of[p]}/ 의 {p} 를 참조한다")
    for line in re.findall(r"^\s*(?:public\s+)?import\b.*", code, re.M):
        if "RequirementDerivation" not in line:
            errors.append(f"{rel}: private import 로 쓴다: {line.strip()}")
    if layer != "trace" and RELATION.search(code):
        errors.append(f"{rel}: 층 사이 관계는 trace/ 에 적는다")
    if layer == "views" and DEFINITION.search(code):
        errors.append(f"{rel}: views/ 에는 모델 요소를 정의하지 않는다")
    if code.count("{") != code.count("}"):
        errors.append(f"{rel}: 중괄호 짝이 맞지 않는다")
    for n in re.findall(r"<'?([\w.\-]+)'?>", code):
        short_names[n].append(str(rel))
for n, where in short_names.items():
    if len(where) > 1:
        errors.append(f"번호 {n} 가 겹친다: {', '.join(where)}")

# sysml-validate가 잡지 못하는 참조: dependency, #derivation, 열거값, flow의 항목
DECL = re.compile(
    r"^[ \t]*(?:(?:abstract|enum|metadata|part|item|action|requirement|connection|port|interface|attribute"
    r"|concern|constraint|assert|def|package|in|out)\s+)+(?:<'?([\w.\-]+)'?>\s*)?('[^'\n]+'|[\w]+)?", re.M)
SEGMENT = r"(?:'[^'\n]+'|\w+)"
declared_in = {}
for rel, (_, code) in files.items():
    names = set()
    for short, name in DECL.findall(code):
        names.update(x.strip("'") for x in (short, name) if x)
    declared_in[expected_package(rel)] = names
enum_names = {n for names in declared_in.values() for n in names}


def check_path(rel, path):
    parts = [x.strip("'") for x in re.findall(SEGMENT, path)]
    if parts[0] not in declared_in:
        errors.append(f"{rel}: 패키지 {parts[0]} 가 없다 ({path})")
        return
    for part in parts[1:]:
        if part not in declared_in[parts[0]]:
            errors.append(f"{rel}: {parts[0]} 에 '{part}' 가 없다")


PATH = SEGMENT + r"(?:::" + SEGMENT + r")+"
for rel, (_, code) in files.items():
    statements = re.findall(r"\bdependency\s+from\s+(.+?)\s+to\s+(.+?);", code, re.S)
    if len(statements) != len(re.findall(r"\bdependency\b", code)):
        errors.append(f"{rel}: dependency 는 'dependency from A to B;' 형태로 쓴다")
    ends = re.findall(r"#(?:original|derive)\s+::>\s+(.+?);", code)
    if len(ends) != 2 * len(re.findall(r"#derivation\b", code)):
        errors.append(f"{rel}: #derivation 하나에 original 과 derive 가 하나씩 있어야 한다")
    for path in [x for pair in statements for x in pair] + ends:
        if re.fullmatch(PATH, path):
            check_path(rel, path)
        else:
            errors.append(f"{rel}: 패키지부터 적은 경로로 쓴다 ({path})")
    for kind, value in re.findall(r"\b(\w+Kind|Importance|CommMeans)::('[^'\n]+'|\w+)", code):
        if value.strip("'") not in enum_names:
            errors.append(f"{rel}: {kind} 에 {value} 가 없다")
    if rel.parts[:2] == ("operational", "behavior"):
        items = collections.defaultdict(set)
        for name, body in re.findall(r"^        action ('[^'\n]+')\s*\{(.*?)^        \}", code, re.M | re.S):
            items[name] = set(re.findall(r"(?:in|out) item (\w+)", body))
        for name, item in re.findall(r"('[^'\n]+')\.((?:in|out)E\d+)", code):
            if item not in items[name]:
                errors.append(f"{rel}: 활동 {name} 에 {item} 이 없다")

# 활동마다 수행 주체 하나, 척도 하나
activities = {}
for rel, (raw, _) in files.items():
    if rel.parts[:2] == ("operational", "behavior") and rel.stem != "Mission":
        for name, num in re.findall(r"^        action '([^']+)'[^\n]*// (M\w+-\d+)", raw, re.M):
            activities[num] = name
        declared = len(re.findall(r"^        action '[^']+'(?!\s*:)", raw, re.M))
        numbered = len(re.findall(r"^        action '[^']+'[^\n]*// M\w+-\d+", raw, re.M))
        if declared != numbered:
            errors.append(f"{rel}: 활동 {declared}개 가운데 번호가 있는 것은 {numbered}개다")


def compare(label, found):
    for n in sorted(set(activities) - set(found)):
        errors.append(f"{n} {activities[n]}: {label} 항목이 없다")
    for n in sorted(set(found) - set(activities)):
        errors.append(f"{n}: 활동은 없는데 {label} 항목이 있다")
    for n, c in collections.Counter(found).items():
        if c > 1:
            errors.append(f"{n}: {label} 항목이 {c}개다")


def text(path):
    return files.get(pathlib.Path(path), ("", ""))[0]


allocation = re.findall(r"allocate '임무'\.[^\n]*\.'([^']+)'\n[^\n]*// (M\w+-\d+)", text("trace/OA_Allocation.sysml"))
compare("수행 배정", [n for _, n in allocation])
for name, n in allocation:
    if n in activities and activities[n] != name:
        errors.append(f"{n}: 배정의 활동 이름이 다르다 ({name} / {activities[n]})")
compare("활동별 척도", [n for n in short_names if re.fullmatch(r"M\d[a-z]?-\d+", n)])
compare("척도와 활동의 연결", re.findall(r"dependency from MOE_\w+::'(M[\w-]+)'", text("trace/MOE_to_Activity.sysml")))

# 교환은 흐름이나 니드라인에 한 번은 쓰여야 한다
used = " ".join(c for r, (_, c) in files.items() if r.parts[0] == "operational" and r.stem != "OA_Exchange")
for n in sorted(n for n in short_names if re.fullmatch(r"E\d+", n)):
    if not re.search(rf": {n};", used):
        errors.append(f"교환 {n}: 어디에도 쓰이지 않는다")

for e in errors:
    print("오류", e)
print(f"파일 {len(files)}개, 활동 {len(activities)}개, 오류 {len(errors)}건")
sys.exit(1 if errors else 0)
