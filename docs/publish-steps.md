# 发布到 GitHub 的三种方式

仓库已经在本地初始化并提交（`main` 分支），下面任选一种。

---

## 方式一：网页上传（不需要命令行，最稳）

适合 github.com 网页能打开的情况。

1. 打开 <https://github.com/new>，Repository name 填 `tx-pet`，选择 Public 或 Private，**不要**勾选 “Add a README file”。
2. 创建后进入仓库，点 **uploading an existing file**。
3. 把本目录下这些内容拖进去（`.git` 文件夹不要拖）：
   - `README.md`、`NOTICE.md`、`CHANGELOG.md`、`.gitignore`
   - `docs/`、`release/`、`scripts/`
4. 提交信息填：`天选姬桌宠 0.2.37-tx.1：基于 Chingyim/Clack-Clack 0.2.37 改造`，点 Commit changes。
5. 进 **Releases → Create a new release**，Tag 填 `v0.2.37-tx.1`，标题填 `天选姬桌宠 0.2.37-tx.1`，把 `release/天选姬桌宠-0.2.37-便携版.zip` 拖到附件区，发布。

> 网页单文件上限 25 MB，本包 4.4 MB，没问题。

---

## 方式二：命令行推送（有 token 时最快）

```powershell
cd C:\Users\asus\DoubaoWork\chats\2026-12-01\new-chat\tx-pet-gh

# 在网页上先建好空仓库，然后：
git remote add origin https://github.com/<你的用户名>/tx-pet.git
git push -u origin main
```

如果推送时提示认证：

- 用户名填 GitHub 用户名
- 密码处填 **Personal Access Token**（Settings → Developer settings → Personal access tokens → Tokens (classic) → 勾 `repo`），不是登录密码

也可以直接用仓库内脚本：

```powershell
$env:GITHUB_TOKEN = "ghp_xxx"
.\scripts\发布到GitHub.ps1 -RepoName tx-pet
```

---

## 方式三：GitHub Desktop

1. 安装 GitHub Desktop，登录账号。
2. File → Add local repository → 选择 `tx-pet-gh` 文件夹。
3. 点 **Publish repository**，取消勾选 “Keep this code private”（若要公开）。

---

## 发布之后的检查清单

- [ ] README 顶部能看到“基于 Clack-Clack（作者 Chingyim）0.2.37 改造”与原项目链接
- [ ] `NOTICE.md` 里写清了许可证状态（上游无 LICENSE，公开分发前需联系作者）
- [ ] Release 里附了 `天选姬桌宠-0.2.37-便携版.zip`
- [ ] 仓库 Description 填：`天选姬主题桌宠，基于 Chingyim/Clack-Clack 0.2.37 改造`

## 关于网络

当前环境实测：

| 目标 | 结果 |
| --- | --- |
| `https://github.com` 网页 | 超时 |
| `git ls-remote https://github.com/...` | `Recv failure: Connection was reset` |
| `https://api.github.com` | 时通时断（200 / 403 / SSL 失败） |
| `https://gitee.com` | 正常 |

也就是说：**当前网络下命令行推送会失败**，需要先开代理，或改用能上网的机器执行方式一 / 方式二。
