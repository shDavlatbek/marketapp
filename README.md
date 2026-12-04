# marketapp

MarketApp, the market.csgo.com desktop client, running in the k3s cluster and shown in the
browser. The image is built on [jlesage/baseimage-gui](https://github.com/jlesage/docker-baseimage-gui),
which runs one GUI app on a virtual display and serves its window as a web page on port 5800.

## Open it

Nothing exposes the app: it has no Service and no hostname, and a NetworkPolicy blocks all
traffic into the pod. Reach it through an SSH tunnel, and keep that window open:

    ssh -L 5800:localhost:5800 emilia-root "k3s kubectl -n marketapp port-forward deploy/marketapp 5800:5800"

Then open https://localhost:5800. The certificate is self-signed, so the browser warns the
first time. Log in as `admin`. Read the password on emilia:

    sudo k3s kubectl -n marketapp get secret marketapp-auth -o jsonpath='{.data.password}' | base64 -d

The app keeps its data (accounts, maFiles, settings) in `/config`, on the volume
`marketapp-config` on emilia's disk. It survives restarts and new versions, but nothing backs
it up, so keep your own copy of the maFiles.

## Add maFiles

1. Open the app as above.
2. Open the panel on the left edge of the page and choose the file manager. It shows only
   `/config/mafiles`. Upload the `.maFile` files there.
3. In MarketApp, add the account and pick its maFile from `/config/mafiles` in the file dialog.

The folder is on the volume, so the files stay after restarts. Delete them there once they are
imported if you don't want two copies.

## Update the app

Download the Linux `.deb` from https://market.csgo.com/en/download and publish it as a release:

    gh release create 4.4.0 market-app_4.4.0_amd64.deb --repo shDavlatbek/marketapp --title "MarketApp 4.4.0"

The release starts the Build workflow, which always uses the newest release. When the build is
done, Argo CD replaces the pod within about 3 minutes.

## How it is deployed

- `Dockerfile`, `startapp.sh` and `machine-id.sh`: the image. The machine id is kept on the
  volume, so a new image is not a new computer to the app or to Steam.
- `.github/workflows/build.yml`: builds the image on GitHub's runners, pushes it to
  `ghcr.io/shdavlatbek/marketapp` and writes its tag into `k8s/kustomization.yaml`.
- `k8s/`: what Argo CD applies to the namespace `marketapp`. The pod runs on emilia only.
- `argocd/marketapp.yaml`: the Argo CD Application. It is not in topup-infra; it was applied
  by hand once (`sudo k3s kubectl apply -f argocd/marketapp.yaml`).

Secrets created by hand in the cluster, never in Git:

- `argocd/marketapp-ssh`: a read-only deploy key of this repository, for Argo CD.
- `marketapp/ghcr`: the image pull secret, a copy of `topup/ghcr`. If that token changes,
  copy it again.
- `marketapp/marketapp-auth`: the web login password.
