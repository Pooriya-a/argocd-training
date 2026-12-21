# Manifest Hydration

To hydrate the manifests in this repository, run the following commands:

```shell
git clone git@github.com:Pooriya-a/argocd-training.git
# cd into the cloned directory
git checkout 260b4b370e35f07c92d1c2596f49c251668efa7e
helm template podinfo . --namespace alab-16-prod --values ./m16/dry/podinfo/values.yaml --values ./m16/dry/podinfo/values-prod.yaml --include-crds
```
