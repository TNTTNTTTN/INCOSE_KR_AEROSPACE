# 검사

파일을 고친 뒤 두 가지를 모두 통과시킨다.

```powershell
python tools/check_model.py      # 폴더, import 방향, 번호, 활동과 척도의 짝, 추적 관계의 이름
npx sysml-validate model         # 문법과 이름 참조 (Node.js 필요)
```

두 검사는 서로 다른 것을 본다. `sysml-validate`는 `dependency`, `#derivation`, 열거값, flow 항목의 이름이 틀려도 넘어가므로 `check_model.py`가 이를 확인한다. 하나만 돌리고 통과했다고 하지 않는다.

`sysml-validate`는 무료로 쓸 수 있는 외부 도구이며 OMG 공식 파서가 아니다. 공식 파서로 확인하지 않았으면 확인했다고 쓰지 않는다.
