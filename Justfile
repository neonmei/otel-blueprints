env := "2-gateway-infra"

build:
  kustomize build  --enable-helm 'patterns/{{env}}' | tee 'szstash/render-{{env}}.yaml'

diff:
  kustomize build  --enable-helm 'patterns/{{env}}' | tee 'szstash/render-{{env}}.yaml' | kubectl diff -f - | true

apply:
  kustomize build  --enable-helm 'patterns/{{env}}'| tee 'szstash/render-{{env}}.yaml' | kubectl apply -f -