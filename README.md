# Pandas 服务端汉化自用版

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

客户端的获取、补丁制作与连接配置方式，请直接参考原项目：
- 原项目地址：[https://github.com/PandasWS/Pandas](https://github.com/PandasWS/Pandas)

---

## 部署提示

- 本仓库**不包含任何个人服务器 IP、数据库连接地址或账号密码**。
- 编译与部署流程完全与原项目一致，部署时请参考原项目 [PandasWS/Pandas](https://github.com/PandasWS/Pandas) 文档：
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
