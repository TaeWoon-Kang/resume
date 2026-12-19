---
published: false
---

# Taewoon Kang 이력서 사이트 작업 가이드

[taewoonkang.com](https://taewoonkang.com/)은 GitHub Pages의 `gh-pages` 브랜치에서 배포하는 단일 페이지 Jekyll 사이트다. 사용자에게는 한국어로 설명하고, 사이트 문구는 기존 영문 표기를 따른다.

## 첫 1분

1. 저장소 루트에서 `git status --short --branch`, `git diff`, `git diff --cached`로 기존 작업을 확인한다. 새 PDF나 이미지는 사용자가 방금 넣은 자료일 수 있다.
2. 이번 요청에 지정된 자료와 사용자의 정정 내용을 우선한다. 과거 CV에 없다는 이유로 새 실적을 삭제하거나, 템플릿의 예시를 본인 이력으로 옮기지 않는다.
3. 바꿀 문구가 여러 곳에 있는지 찾는다. 예를 들어 방문연구원 이력은 아래 명령으로 사진 아래 상태 문구와 경력 항목을 함께 찾을 수 있다.

```sh
rg -n 'Visiting Scholar|USC' _config.yml _data _layouts _includes
```

`index.html`은 `_layouts/resume.html`을 불러온다. 이 레이아웃에서 `site.resume_*`은 `_config.yml`, `site.data.awards`는 `_data/awards.yml`을 가리킨다. 목록은 YAML에 적힌 순서대로 표시된다.

## 요청별 수정 위치

| 요청 | 원본 | 함께 확인할 부분 |
| --- | --- | --- |
| 직함, 소속, 소개, 연락처 | `_config.yml` | 상단과 하단이 일부 값을 공유한다. 사진은 `images/avatar.jpg`, 표시 조건은 문자열 `resume_avatar: "true"`다. |
| GitHub, LinkedIn, CV 버튼 | `_config.yml`의 `resume_social_links` | 화면은 `_includes/icon-links.html`, 인쇄용 목록은 `_includes/print-social-links.html`에서 구성한다. |
| 연구 관심사 | `_data/interests.yml` | 상단 Focus와 Research 소개 문장은 레이아웃에 직접 적혀 있다. |
| 논문, DOI, 발표 자료 | `_data/publications.yml` | 국제 논문은 카드, 국내 논문은 접힌 목록으로 표시한다. |
| 연구 경력, 조교 | `_data/experiences.yml`의 `research_experience`, `teaching_assistant` | 방문연구원 상태와 조교 전체 기간, 학교명은 레이아웃에서도 확인한다. |
| 학력, 과거 연구 프로젝트, 기술 | `_data/education.yml`, `_data/projects.yml`, `_data/skills.yml` | Background 안에 표시된다. 학위와 전공 사이의 `in`은 레이아웃이 넣는다. |
| 수상, 지원금 | `_data/awards.yml` | `title`, `institution`, `date`를 채워 최신 항목을 위에 둔다. ATC 2026 Student Travel Grant의 날짜는 `Nov. 2026`이다. |
| 학회 위원 활동 | `_data/experiences.yml`의 `academic_committee` | Academic Service는 Awards & honors 바로 아래에 둔다. 첫 줄에 `role`과 `year`, 다음 줄에 `organization`이 나온다. |
| 개인 앱 | `_data/side_projects.yml`, `images/projects/` | 하단의 PDFListener, Token Tracker 순서를 유지한다. 두 버튼이 항상 출력되므로 `url`과 `app_store_url`을 모두 확인한다. |
| 색상, 배치 | `_sass/_variables.scss`, `_sass/_resume.scss` | `css/main.scss`가 스타일을 불러온다. 고려대 크림슨은 `$forest`의 `#862633`이며 `_includes/head.html`의 `theme-color`에도 쓰인다. |

## CV와 논문 갱신

**CV 파일 교체와 본문 수정은 별개다.** CV 버튼은 `resume_social_links.resume_cv_url`이 가리키는 `files/cv/cv.pdf`를 연다. “CV를 기준으로 업데이트” 요청이면 PDF의 각 항목을 위 원본과 대조한다. “CV 버튼 파일 교체” 요청이면 기존 공개 경로를 유지하고 새 PDF가 열리는지 확인한다.

**논문을 추가하거나 출판 상태를 바꿀 때**는 먼저 제목으로 기존 항목을 찾는다. 같은 논문이 정식 출판되면 기존 항목을 갱신한다.

- `international`에는 `title`, `authors`, `venue`, `year`, `type`, `short`를 기존 형식으로 넣는다. 저자 순서와 이름 철자를 원문과 대조한다.
- 게재 예정이면 LogPIM과 FLASH처럼 `status: "To appear"`를 쓴다. 프리프린트가 있다는 이유만으로 이 표시를 지우지 않는다.
- DOI는 SoftmaxPIM처럼 `doi: "10.1109/LCA.2026.3716671"`로 적는다. 레이아웃이 `https://doi.org/`를 붙인다. 자료가 없는 선택 필드는 생략한다.
- 공개용 논문은 `files/publications/`에 두고 `pdf: "/files/publications/LogPIM_pre_print.pdf"`처럼 연결한다. `pdf`와 `slides`에는 외부 HTTPS 주소도 쓸 수 있다. 로컬 주소에 `/resume/`을 붙이지 않는다.
- `domestic`은 연도, 제목, 저자, 학술지·학회명만 출력한다. 국내 논문에 버튼을 추가하려면 레이아웃의 `domestic-publications`도 수정한다.

## 로컬 검증

macOS에서 `./run_site.sh`를 실행하고 [로컬 사이트](http://127.0.0.1:4000/)를 연다. 스크립트가 Homebrew Ruby 3.3을 선택하고 필요한 gem을 설치한다. Ruby가 없으면 `brew install ruby@3.3`, 포트가 사용 중이면 `RESUME_PORT=4001 ./run_site.sh`를 사용한다. `_config.yml`을 바꾸면 서버를 재시작한다.

서버 없이 확인할 때는 아래처럼 빌드한다. 첫 실행에서 의존성이 없다면 같은 Ruby 환경에서 `bundle install`을 먼저 실행한다.

```sh
export PATH="$(brew --prefix ruby@3.3)/bin:$PATH"
bundle exec jekyll build
git diff --check
```

- **내용**은 `_site/index.html`에서 확인한다. 예를 들어 `rg -n 'Nov\. 2026|ATC 2026 Student Travel Grant|Academic Service' _site/index.html`로 수상 날짜와 섹션 순서를 확인할 수 있다.
- **첨부 파일**은 실제 버튼을 눌러 확인한다. CV 교체 후 `cmp files/cv/cv.pdf _site/files/cv/cv.pdf`가 출력 없이 성공하면 빌드에 같은 파일이 포함된 것이다.
- **화면**을 바꿨다면 넓은 화면과 휴대폰 폭에서 긴 논문 제목, 버튼 줄바꿈, 국내 논문 펼치기를 확인한다. `_site/`는 빌드 결과이므로 수정은 원본에 적용한다.

## Git 업로드

명령어만 요청하면 실행하지 않는다. 실제 업로드 요청이면 `git status --short --branch`와 `git remote -v`로 `gh-pages`와 `origin`의 대상 저장소 `TaeWoon-Kang/resume`을 확인한다.

**`./upload_git.sh`는 확인 없이 `git add --all`을 실행한다.** 새 파일과 삭제까지 전부 이번 요청에 포함될 때만 사용한다. 다른 작업이 섞여 있으면 스크립트를 실행하지 말고 업로드 범위를 먼저 확인한다.

스크립트는 변경이 있으면 날짜·시간·시간대로 커밋하고, 원격을 가져와 현재 브랜치를 rebase한 뒤 push한다. 새 변경이 없어도 기존 로컬 커밋이 올라갈 수 있다. 빌드는 별도로 수행한다.

충돌로 멈추면 `git status`로 충돌 파일을 확인하고 양쪽 변경을 대조한다. 도메인 변경 요청이 없다면 `CNAME`은 `taewoonkang.com`으로 유지한다. 해결한 파일만 `git add`하고 `GIT_EDITOR=true git rebase --continue`로 진행한다. rebase 완료 후 다시 검증하고 일반 push를 사용한다. 강제 push로 원격 이력을 덮어쓰지 않는다.
