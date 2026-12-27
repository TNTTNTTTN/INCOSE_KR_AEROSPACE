# GitHub 협업 사용 설명서

대상: Aerospace 팀 (김다운, 박승훈, 이수). Git이 처음이어도 이 순서대로 하면 된다.

## 0. 처음 한 번: 저장소 만들기 (담당: 이수)

1. GitHub에서 새 저장소를 **Private** 으로 만든다. README, .gitignore는 추가하지 않는다(여기 이미 있다).
2. `INCOSE` 폴더에서 PowerShell을 열고 실행한다.

```powershell
git init -b main
git add .
git commit -m "베이스라인: INCOSE Korea 항공우주부문 프로젝트"
git remote add origin https://github.com/<계정>/<저장소>.git
git push -u origin main
```

3. 저장소의 Settings > Collaborators 에서 팀원을 초대한다.
4. Settings > Branches(또는 Rules)에서 `main` 직접 push를 막고 Pull Request 승인 1명을 요구한다.
   (Private 저장소의 브랜치 보호는 요금제에 따라 제한될 수 있다. 안 되면 팀 약속으로 지킨다.)

참고: OneDrive 동기화 폴더 안의 Git 저장소는 충돌 파일이 생길 수 있다. 가능하면 OneDrive 밖(예: `C:\dev\`)에 clone 한다.

## 1. 처음 한 번: 팀원 환경 준비

1. 초대 메일을 수락한다.
2. Git(git-scm.com)과 VS Code를 설치한다.
3. 이름과 메일을 설정한다.

```powershell
git config --global user.name "이름"
git config --global user.email "GitHub에 등록한 메일"
```

4. `git clone https://github.com/<계정>/<저장소>.git`
5. VS Code에서 폴더를 열고 SysIDE 확장을 설치한다.

## 2. 매번 작업하는 순서

```powershell
git switch main
git pull                              # 최신 받기
git switch -c moe/threshold-update    # 작업 브랜치 만들기
# ... 파일 수정, VS Code 진단 창에 오류가 없는지 확인 ...
python tools/check_model.py           # 디렉터리 규격 검사
npx sysml-validate model              # 문법 검사 (Node.js 필요)
git status
git add model/requirements/MOE.sysml
git commit -m "MOE: L1 한계값 0.80으로 변경 (12/13 회의)"
git push -u origin moe/threshold-update
```

그다음 GitHub에서 **Pull Request** 를 만들고, 다른 팀원이 확인하면 **Squash and merge** 한다.

VS Code만 써도 된다: 왼쪽 아래 브랜치 이름 클릭(새 브랜치) → 소스 제어 탭에서 커밋 → Publish Branch.

## 3. 팀 약속

| 항목 | 약속 |
|---|---|
| 브랜치 이름 | `moe/...`, `ov1/...`, `ov5b/...`, `av1/...`, `model/...`(여러 층을 함께 바꿀 때), `docs/...` |
| 커밋 메시지 | `영역: 무엇을 바꿨는지 (근거 회의 날짜)` |
| PR 크기 | 파일 1~3개. 작게 자주 |
| 담당(제안) | MOE: 박승훈, 문헌 보완과 MoE 계산 도구: 김다운, OV·저장소: 이수 |
| 값 변경 | `@Basis` 갱신, PR 설명에 근거를 적는다 |
| 번호 | L, M, E, N, R 등 모든 번호는 재사용하거나 다시 매기지 않는다. 폴더와 작성 규격은 `docs/guide/`를 따른다 |

PR을 확인할 때: 두 검사와 SysIDE 오류 0건, 근거 표시, 번호 유지, 사람이 정할 일을 시스템이 혼자 정하는 흐름이 없는지(MoE-10).

## 4. 충돌이 났을 때

```powershell
git switch main
git pull
git switch <내 브랜치>
git merge main
```

`<<<<<<<`, `=======`, `>>>>>>>` 표시가 있는 곳을 VS Code에서 골라 고친 뒤 `git add`, `git commit` 한다.
같은 요구 값을 서로 다르게 바꿨다면 혼자 정하지 말고 팀에 묻는다.

## 5. 하지 말 것

- `main` 에 직접 push, `git push --force`
- 회의록, 교수님 자료, 회사 자료, 개인정보 커밋 (원본 문서는 팀 공유 드라이브에 둔다)
- 저장소를 Public 으로 바꾸기 (팀과 교수님 확인 전)
