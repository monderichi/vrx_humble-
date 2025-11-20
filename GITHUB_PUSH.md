# GitHub Push Instructions

## Step 1: Create a New Repository on GitHub

1. Go to [https://github.com/new](https://github.com/new)
2. Repository name: `vrx-ros2-humble-setup` (or your preferred name)
3. Description: "VRX simulation setup guide for ROS 2 Humble and Gazebo Garden"
4. Make it **Public** or **Private** (your choice)
5. **DO NOT** initialize with README, .gitignore, or license (we already have these)
6. Click "Create repository"

## Step 2: Push Your Code

After creating the repository on GitHub, run these commands:

```bash
cd ~/vrx_ws/vrx-setup

# Change default branch to main
git branch -M main

# Add remote (replace YOUR_USERNAME with monderichi)
git remote add origin https://github.com/monderichi/vrx-ros2-humble-setup.git

# Push to GitHub
git push -u origin main
```

**Note**: You may be prompted for your GitHub username and password. If using a personal access token for authentication, use the token as your password.

## Step 3: Verify

Visit your repository at: `https://github.com/monderichi/vrx-ros2-humble-setup`

You should see:
- README.md with setup instructions
- install.sh script
- config/wamv_spawn.yaml
- .gitignore

## Alternative: Using SSH

If you have SSH keys set up with GitHub:

```bash
git remote set-url origin git@github.com:monderichi/vrx-ros2-humble-setup.git
git push -u origin main
```

## Future Updates

After making changes:

```bash
cd ~/vrx_ws/vrx-setup
git add -A
git commit -m "Description of your changes"
git push
```
