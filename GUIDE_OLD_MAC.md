
# 🖥️ Setup on OLD Mac (Backup & Sync)

## 1. Export Brew packages
```bash
brew bundle dump --file=~/Brewfile
```

Copy Brewfile into repo.

## 2. Copy SSH keys
```bash
cp -r ~/.ssh ./ssh_backup
```

## 3. Push dotfiles to Git
```bash
git init
git add .
git commit -m "init dotfiles"
git remote add origin <your-repo>
git push -u origin main
```

## 4. Optional (Node global packages)
```bash
npm list -g --depth=0 > global-packages.txt
```

---

✅ Done — now ready for new machine
