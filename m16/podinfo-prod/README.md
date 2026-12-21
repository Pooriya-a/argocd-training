# Manifest Hydration

To hydrate the manifests in this repository, run the following commands:

```shell
git clone git@github.com:Pooriya-a/argocd-training.git
# cd into the cloned directory
git checkout 5f61c368a0d9155961cd0622562da0897577c67a
helm template podinfo . --namespace alab-16-prod --values ./m16/dry/podinfo/values.yaml --values ./m16/dry/podinfo/values-prod.yaml --include-crds
```
