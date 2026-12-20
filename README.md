# Lab 13: CI/CD with AWS CodePipeline

React app (from the Lab 11 sample) deployed to EC2 through AWS CodePipeline.

- `buildspec.yml`: used by CodeBuild. Installs packages with npm, runs `npm run build`, and outputs the `build` folder with `appspec.yml` and `scripts`.
- `appspec.yml`: used by CodeDeploy. Copies `build` to `/usr/share/nginx/html` on the EC2 instance and runs the hook scripts.
- `scripts/before_install.sh`: removes the old website files.
- `scripts/restart_nginx.sh`: sets permissions and restarts Nginx.

Pipeline: GitHub (source) -> CodeBuild (build) -> CodeDeploy (deploy to the EC2 instance with tag Name = lab13-web).
