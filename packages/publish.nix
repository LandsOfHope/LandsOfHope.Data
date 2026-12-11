{
  pkgs,
  inputs,
  ...
}:
pkgs.writeShellApplication {
  meta.description = "Uploads the generated data tree to an S3-compatible bucket.";
  name = "publish-landsofhope-cdn-data";
  runtimeInputs = [ pkgs.awscli ];
  text = ''
    #!/usr/bin/env bash
    set -euo pipefail

    AWS_ACCESS_KEY_ID=$1
    shift
    AWS_SECRET_ACCESS_KEY=$1
    shift
    AWS_ENDPOINT_URL=$1
    shift
    BUCKET_NAME=$1
    shift

    cd ${inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.landsofhope-cdn-data}
    AWS_ACCESS_KEY_ID="$AWS_ACCESS_KEY_ID" \
    AWS_SECRET_ACCESS_KEY="$AWS_SECRET_ACCESS_KEY" \
    AWS_ENDPOINT_URL="$AWS_ENDPOINT_URL" \
      aws s3 sync . "s3://$BUCKET_NAME" \
        --exact-timestamps --delete \
        --region=auto
  '';
}
