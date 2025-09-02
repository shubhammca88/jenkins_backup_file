# Jenkins Backup Restoration

This repository contains a complete Jenkins backup with all user data, configurations, and jobs.

## Quick Start

```bash
# Build the Jenkins image with restored data
docker build -t jenkins-restored .

# Run Jenkins with your old data
docker run -p 8080:8080 jenkins-restored
```

## What's Included

- **User accounts and permissions** - All existing users preserved
- **Jobs and pipelines** - Complete job configurations and history
- **Plugins** - All installed plugins and their configurations
- **System settings** - Security, credentials, and system configurations
- **Node configurations** - Agent and build node settings

## Access

Jenkins will start with:
- Same user accounts and passwords
- All previous jobs and configurations
- Skip setup wizard (direct access to restored state)

Access at: `http://localhost:8080`

## Files

- `dockerfile` - Builds Jenkins with backup data
- `.dockerignore` - Excludes only runtime files to keep image size minimal
- `jenkins_backup/` - Complete Jenkins home directory backup