# Setup Instructions for MarcoPolo Configuration Repository

## Step 1: Create GitHub Repository

You have two options:

### Option A: Using GitHub Web Interface (Recommended if you don't have gh CLI)

1. Go to https://github.com/organizations/immersa-co/repositories/new
   - If you're not part of the `immersa-co` organization, you may need to:
     - Create the organization first at https://github.com/organizations/new
     - Or use your personal account and update the organization name later

2. Repository settings:
   - **Repository name**: `luminatewealth-ai`
   - **Description**: MarcoPolo configuration for LuminateWealth AI data infrastructure
   - **Visibility**: Private (recommended for config files)
   - **Do NOT** initialize with README, .gitignore, or license (we already have these)

3. Click "Create repository"

### Option B: Using GitHub CLI (if installed)

```bash
# Install gh CLI if not already installed (macOS)
brew install gh

# Login to GitHub
gh auth login

# Create the repository in the immersa-co organization
gh repo create immersa-co/luminatewealth-ai --private --description "MarcoPolo configuration for LuminateWealth AI"
```

## Step 2: Push to GitHub

Once the repository is created on GitHub, run these commands from the `luminatewealth-ai-config` directory:

```bash
cd /Users/ashhome/Documents/FlutterApps/SaadsLumi/MarcoPolo/luminatewealth-ai-config

# Add the remote (replace with your actual repo URL if different)
git remote add origin https://github.com/immersa-co/luminatewealth-ai.git

# Verify remote
git remote -v

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 3: Verify MarcoPolo Connection

After pushing to GitHub:

1. Wait a few moments for MarcoPolo to sync
2. Try selecting a tenant:
   ```
   select_tenant()
   ```

3. List datasources:
   ```
   list_datasources()
   ```

## Step 4: Set up PostgreSQL Database (if not already done)

```bash
# Create the database
createdb marcopolo_demo

# Run the setup script from the parent directory
psql -d marcopolo_demo -f ../setup-database.sql

# Verify
psql -d marcopolo_demo -c "SELECT * FROM customers;"
```

## Troubleshooting

### Repository Access Issues
- Ensure you have admin access to the `immersa-co` organization
- Check that your GitHub token has the right permissions
- Verify the repository name matches exactly: `luminatewealth-ai`

### MarcoPolo Still Can't Find Repository
- Check the repository is at: https://github.com/immersa-co/luminatewealth-ai
- Ensure it's accessible (not deleted or renamed)
- Wait a few minutes for GitHub's systems to sync
- Try logging out and back into MarcoPolo if applicable

### Need to Use a Different Organization?
If you need to use a different GitHub organization or your personal account:

1. Create the repo there first
2. Contact MarcoPolo support to update the organization mapping
3. Or update your account email domain to match the organization

## Next Steps

Once everything is set up, you can:
1. Use the example queries in `models/POSTGRES/`
2. Follow the demo flow in `../demo-queries.md`
3. Create additional queries as needed
4. Configure additional datasources in `tenants/default/datasources.yaml`
