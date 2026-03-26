
# 💻 Setup on NEW Mac

## 1. Clone repo
```bash
git clone <your-repo>
cd dotfiles
```

## 2. Run setup
```bash
chmod +x install.sh
./install.sh
```

## 3. Restore SSH key
```bash
cp -r ssh_backup/* ~/.ssh/
chmod 600 ~/.ssh/*
```

## 4. Restart terminal

---

## ✅ Result
- Dev tools installed
- Terminal configured
- Ready to code

---

## ⚡ Optional

### Install Node version
```bash
nvm install --lts
nvm use --lts
```

### Install global packages
```bash
cat global-packages.txt | xargs npm install -g
```
