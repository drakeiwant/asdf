# Windows 실행 가이드

이 프로젝트는 **Vite + React + TypeScript** 앱입니다.
윈도우에서는 아래 두 가지 방법 중 하나로 실행할 수 있습니다.

## 1) 개발서버로 실행 (추천)
1. Node.js LTS 설치: https://nodejs.org
2. 프로젝트 폴더에서 `START_WINDOWS_DEV.bat` 더블클릭
3. 브라우저에서 `http://localhost:3000` 로 접속 (자동으로 열립니다)

## 2) 빌드 후 파일로 열기 (dist/index.html 더블클릭)
1. Node.js LTS 설치: https://nodejs.org
2. 프로젝트 폴더에서 `START_WINDOWS_BUILD_AND_OPEN_DIST.bat` 더블클릭
3. `dist/index.html` 이 생성됩니다.
4. 이후에는 `dist/index.html` 을 더블클릭해서 바로 열 수 있습니다.

> 참고: `vite.config.ts`에 `base: "./"`를 설정해 두어,
> build 결과물이 `file://`로도 열리도록 했습니다.

## 3) Vercel 배포
- 루트에 `vercel.json`을 추가했습니다.
- Build Command: `npm run build`
- Output Directory: `dist`
