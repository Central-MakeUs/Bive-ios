# BIVE iOS

현재 개발 중이며, 예상 출시일은 **2027년 1월 31일**입니다.

## 1️⃣ 사용 예정 기술 스택

| 영역 | 기술 스택 |
| --- | --- |
| Language | Swift |
| UI & Layout | UIKit, Auto Layout, SnapKit |
| Architecture | MVVM, Clean Architecture |
| Reactive & Concurrency | RxSwift, GCD, Swift Concurrency |
| Networking & Images | URLSession, Alamofire, Kingfisher |
| Testing & Profiling | Swift Testing, Instruments |
| CI/CD | GitHub Actions, Fastlane |

## 2️⃣ 중점 개발 과제

### 앨범 이미지 로딩 최적화

INFRAME 공동 앨범에서는 여러 멤버가 올린 고해상도 사진을 한 화면에 모아 봅니다. 작은 썸네일을 표시할 때도 원본 해상도로 사진을 디코딩하면 메모리 사용량이 급증하고 스크롤이 끊길 수 있습니다.

- **이미지 다운샘플링**: 앨범 목록에서는 셀 크기와 화면 배율에 맞춰 사진을 디코딩하고, 상세 화면에서만 고해상도 이미지를 불러올 계획입니다.
- **메모리·디스크 캐싱**: Kingfisher로 크기별 썸네일을 캐싱해 스크롤을 되돌리거나 앨범을 다시 열 때 같은 사진을 반복해서 다운로드하고 처리하는 비용을 줄일 예정입니다.
- **셀 재사용과 요청 관리**: 빠르게 스크롤할 때 화면을 벗어난 셀의 이미지 요청을 취소하고, 늦게 도착한 응답이 재사용된 셀에 다른 사진을 표시하지 않도록 사진 ID를 확인할 계획입니다.
