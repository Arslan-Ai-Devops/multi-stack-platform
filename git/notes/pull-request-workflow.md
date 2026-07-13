# Pull Request Workflow — G-5

## What is a Pull Request (PR)?
A Pull Request is a request to merge your branch into another branch.
It allows team members to review code before it goes to main.

## PR Workflow — Step by Step
1. Create feature branch from main
2. Make changes + commit
3. Push branch to GitHub
4. Open PR on GitHub
5. Team reviews code
6. PR approved + merged to main
7. Delete feature branch
8. git pull on local main

## PR Best Practices
- One PR = One feature/fix (small and focused)
- Always branch from latest main
- Write clear PR title and description
- Link related issues in PR description
- Never merge your own PR in team projects

## PR Title Convention
feat: add nginx reverse proxy config
fix: resolve 404 on python route
docs: update README with live URLs
chore: add gitattributes for line endings

## Branch Strategy
main     → production ready — always stable
feature/ → new features
fix/     → bug fixes
docs/    → documentation only