# 仙境传说模拟器（Pandas 汉化自用版）

> **版本说明**
> - **游戏模式**：复兴后版本（**Renewal / RE**），主线任务覆盖至 **EP 18（祈祷的方向）**，完整支持全系四转职业、扩展四转及喵族四转（灵媒师）
> - **模拟器版本**：**Pandas v1.2.5**（基于 rAthena 复兴后架构）
> - **封包与客户端版本**：**`PACKETVER 20211117`**（对应 kRO 复兴后 `2021-11-17 Ragexe` 客户端）
> - **语言与编码**：简体中文（服务端 NPC / 魔物名称统一 **GBK / CP936** 编码）

本项目派生自开源项目 **[PandasWS/Pandas（熊猫模拟器）](https://github.com/PandasWS/Pandas)**（基于 **[rAthena](https://github.com/rathena/rathena)** 构建）。

本项目**不对原模拟器核心功能做魔改**，仅在原项目基础上，结合开源社区资料（[rAthena-ZhCN/rAthenaZhCN](https://github.com/rAthena-ZhCN/rAthenaZhCN)）与 **AI 翻译**，对服务端的大部分任务对话脚本、魔物名称及少量自定义道具做了简体中文汉化与个人娱乐向调整。

---

## 主要改动说明

1. **NPC 任务与对话脚本汉化（`npc/`）**
   - 覆盖复兴后（Renewal）与通用目录下全部启用中的 575 个 NPC 对话脚本（含主线任务、转职任务、新手学院、各城镇 NPC、副本及冷门任务如无名岛、EP18、料理任务、飞虫巢穴等），统一采用 **GBK** 编码以适配简体中文客户端显示。
   - 修复了部分脚本函数兼容性问题，保证 Pandas 服务端启动零脚本报错。
2. **魔物名称汉化（`db/re/mob_db.yml`）**
   - 全量 2,555 只魔物显示名称（`Name`）均已汉化为简体中文（GBK 编码），完整保留原版数值、AI 与掉落配置。
3. **少量自定义便利道具与配置模板**
   - `db/import-tmpl/item_db.yml`：将苍蝇翅膀（`601`）、蝴蝶翅膀（`602`）调整为 `Weight: 0`（无重量），并新增无限次使用的 0 重量道具「万能转职书」（ID `50000`）。
   - `npc/custom/universal_job_book.txt`：配套「万能转职书」全中文脚本，支持跨系任意切换一转/二转/进阶二转/三转/四转/扩展/喵族职业，并附带免费洗技能、洗属性、领白金技能、回满血蓝功能。
   - `npc/custom/jobmaster.txt`：启用并汉化普隆德拉「转职大师」NPC（`prontera 153, 193`）。
   - `conf/import-tmpl/battle_conf.txt`：附带 100 倍经验与 100 倍掉落倍率配置模板（按需调整）。

---

## 客户端说明

**本仓库不提供任何客户端文件、GRF 资源或客户端汉化补丁。**

客户端的获取与基础配置方式请直接参考原项目：[https://github.com/PandasWS/Pandas](https://github.com/PandasWS/Pandas)。

### 本次适配参考概览
- **适配客户端版本**：kRO 复兴后客户端，主程序版本为 **`2021-11-17`（`Ragexe`，对应服务端 `PACKETVER 20211117`）**。
- **主要改造流程（仅作思路参考）**：
  1. **主程序补丁**：使用客户端补丁工具（如 WARP / NEMO）对原版主程序做常规解锁（读取本地目录、解除中文显示限制、启用自定义脚本等）。
  2. **显示兼容处理**：配置 DirectX 渲染兼容层（如 `dgVoodoo2`），适配现代 Windows 系统画面显示。
  3. **服务器连接配置**：修改客户端连接配置文件，指向自建服务端地址、端口与简体中文语言配置。
  4. **客户端文本汉化**：整合开源中文汉化资源并补齐缺失的任务日志、推荐任务、城镇指南、成就、提示盒与系统界面文案，统一采用 GBK 编码。
  5. **自定义道具同步**：将服务端新增或修改的道具名称、说明与图标映射同步到客户端物品信息表中。
- 以上客户端补丁排查、配置调整与文本批量汉化等工作，**均可直接交给 AI 助手来协助完成**。

---

## 部署提示

### 方式一：Docker 快速部署（免编译，推荐）

推荐使用本仓库自动构建并发布在 GitHub Container Registry（GHCR）的预编译极简镜像（基于 `ubuntu:22.04`，无需自行编译，运行内存约 440 MB）：

- **推荐镜像地址**：
  - `ghcr.io/fredzhu1987/pandas-ro:latest`（最新汉化版）
  - `ghcr.io/fredzhu1987/pandas-ro:v1.2.5-zh`（固定版本）
- **镜像主页**：https://github.com/fredzhu1987/Pandas/pkgs/container/pandas-ro

#### 快速启动（`docker compose`）

```bash
docker pull ghcr.io/fredzhu1987/pandas-ro:latest

cd docker
cp .env.example .env
# 编辑 .env，填写你的 PUBLIC_IP（客户端连接地址）与 MySQL 数据库连接信息
docker compose up -d
```

#### 或使用单条 `docker run` 启动

```bash
docker run -d --name pandas-ro --restart unless-stopped \
  -p 6900:6900 -p 6121:6121 -p 5121:5121 \
  -e PUBLIC_IP=你的服务器IP \
  -e DB_HOST=你的数据库地址 \
  -e DB_PORT=3306 \
  -e DB_USER=ragnarok \
  -e DB_PASS=你的数据库密码 \
  -e DB_NAME=ragnarok \
  -v $(pwd)/data:/data \
  ghcr.io/fredzhu1987/pandas-ro:latest
```

- **外部 `/data` 映射（`./data:/data`）**：首次启动会自动初始化以下可编辑目录，改完配置重启容器即生效，无需重建镜像：
  - `data/conf/import/`：经验/掉落倍率（`battle_conf.txt`）、GM 权限等配置
  - `data/db/import/`：道具、奖品、掉落、魔物覆写（含 0 重量翅膀与万能转职书 `item_db.yml`）
  - `data/npc/custom/` 与 `data/npc/scripts_custom.conf`：自定义 NPC 脚本（含万能转职书、转职大师）
  - `data/override/`：按相同相对路径放入任意 `npc/`、`db/`、`conf/` 文件，启动时自动覆写生效
  - `data/log/`：服务端日志持久化
- 如需自行从源码构建镜像，可在仓库根目录执行：
  ```bash
  docker build -f docker/Dockerfile -t ghcr.io/fredzhu1987/pandas-ro:v1.2.5-zh .
  ```

### 方式二：传统编译部署

- 编译与部署流程完全与原项目一致，请参考原项目 [PandasWS/Pandas](https://github.com/PandasWS/Pandas) 文档：
  1. 复制 `conf/import-tmpl/` 到 `conf/import/`、`db/import-tmpl/` 到 `db/import/`、`conf/msg_conf/import-tmpl/` 到 `conf/msg_conf/import/`；
  2. 在 `conf/inter_athena.conf`（或 `conf/import/inter_conf.txt`）及 `conf/char_athena.conf` / `conf/map_athena.conf` 中填入你自己的数据库地址、账号密码与服务器 IP；
  3. 导入 `sql-files/` 下的数据库表结构后启动 `login-server`、`char-server`、`map-server`。
- 修改 `npc/` 与 `db/re/mob_db.yml` 时请保持 **GBK（CP936）** 编码，以免游戏内出现中文乱码。

---

## 致谢与许可

- 原项目：[PandasWS/Pandas](https://github.com/PandasWS/Pandas)
- 上游模拟器：[rAthena](https://github.com/rathena/rathena)
- 开源中文参考：[rAthena-ZhCN/rAthenaZhCN](https://github.com/rAthena-ZhCN/rAthenaZhCN)
- 开源协议遵循原项目 GPLv3（详见 [LICENSE](LICENSE)）。
