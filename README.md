# CloudNova — DevOps HTML Practice Project

A responsive static website made with HTML, CSS, and JavaScript. It is intentionally small so you can use it as the application source for DevOps labs.

## Project structure

```text
devops-html-lab/
├── index.html
├── assets/
│   ├── style.css
│   └── app.js
├── Dockerfile
├── Jenkinsfile
├── .dockerignore
├── .gitignore
└── README.md
```

## 1. Run locally

Open `index.html` in your browser, or start a simple local web server:

```bash
python3 -m http.server 8000
```

Open `http://localhost:8000`.

## 2. Git and GitHub practice

```bash
git init
git add .
git commit -m "Initial CloudNova HTML application"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/devops-html-lab.git
git push -u origin main
```

Replace the repository URL with your own GitHub repository.

## 3. Docker practice

Build and run:

```bash
docker build -t cloudnova-html:1.0 .
docker run -d --name cloudnova -p 8085:80 cloudnova-html:1.0
```

Open `http://YOUR-SERVER-PUBLIC-IP:8085`.

Useful commands:

```bash
docker ps
docker logs cloudnova
docker stop cloudnova
docker rm cloudnova
docker images
```

Make sure the server firewall / AWS security group allows inbound TCP port `8085` from your IP.

## 4. Jenkins pipeline practice

1. Install Jenkins, Git, and Docker on the Jenkins agent that will execute the pipeline.
2. Ensure the Jenkins agent user can run Docker commands.
3. Push this project to GitHub.
4. Create a **Pipeline** job in Jenkins.
5. Select **Pipeline script from SCM**, choose Git, enter your repository URL and branch `main`.
6. Set the script path to `Jenkinsfile`.
7. Run the pipeline.

The included pipeline checks the files, builds a Docker image, replaces the previous lab container, and verifies the site with `curl`. It maps host port `8085` to container port `80`.

If your Jenkins agent does not have permission to access Docker, fix Docker permissions for that agent user and reconnect the agent before running the pipeline. Avoid solving this by blindly adding broad privileges in production.

## 5. Suggested DevOps lab exercises

- Change the heading in `index.html`, commit, push, and rebuild.
- Create a `dev` branch and merge a pull request into `main`.
- Configure a GitHub webhook to trigger Jenkins.
- Add a Jenkins stage to run HTML validation.
- Tag the Docker image with `latest` and the build number.
- Push the image to Docker Hub or Amazon ECR.
- Deploy the image on an EC2 instance.
- Configure Nginx reverse proxy and HTTPS as an extension.
- Add a rollback stage that redeploys the previous image tag.

## Notes

- This is a static HTML project; it does not require Maven, Java, or a database.
- The Jenkinsfile assumes Docker and `curl` are installed on the Jenkins execution agent.
- For a real production setup, use managed credentials, pinned image versions, restricted network access, and a proper deployment strategy.
