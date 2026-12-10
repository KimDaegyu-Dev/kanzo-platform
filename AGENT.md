# 저장소 규칙

- `main`에 push하면 Argo CD가 바로 배포합니다. 작업은 브랜치에서 하고 PR로 올립니다.
- Argo CD Application 정의는 home-server-desktop에 있습니다. 여기서는 만들지 않습니다.
- PVC에는 `argocd.argoproj.io/sync-options: Prune=false,Delete=false`를 붙입니다.
- 비밀값, 토큰, kubeconfig, `.env`는 커밋하지 않습니다. 비밀은 Vault에 두고 VSO로 가져옵니다.
- 변경 뒤에는 `bash scripts/test.sh`와 `k3s kubectl kustomize platform/<이름>`을 실행합니다.
- 로컬에서 확인한 것과 클러스터에서 확인하지 않은 것을 구분해서 보고합니다.
