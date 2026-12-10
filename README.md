# Kanzo platform

Kanzo 보드, Hermes 에이전트 워커, 실행 sandbox의 소스와 Kubernetes 매니페스트입니다.
클러스터 자체는 [home-server-desktop](https://github.com/KimDaegyu-Dev/home-server-desktop)이 관리하고,
그 저장소의 Argo CD Application(`kanzo`, `kanzo-agent-worker`, `kanzo-sandbox`)이 이 저장소의 `platform/`을 배포합니다.

```text
platform/   Argo CD가 배포하는 Kustomize 디렉터리
images/     로컬 컨테이너 이미지 Dockerfile
scripts/    이미지 빌드, Vault role 생성, 테스트
docs/       설계(roadmap), 진행 상태, 워커 동작
versions.yml  빌드 스크립트가 읽는 버전 고정
```

## 새 클러스터에 올릴 때

home-server-desktop의 부트스트랩을 마친 뒤 이미지를 K3s containerd에 넣습니다.

```bash
sudo bash scripts/build-kanzo.sh
sudo bash scripts/build-kanzo-agent-worker.sh
sudo bash scripts/build-kanzo-sandbox.sh
sudo bash scripts/bootstrap-kanzo-vault.sh
```

## 테스트

```bash
pip install ruamel.yaml
bash scripts/test.sh
```
