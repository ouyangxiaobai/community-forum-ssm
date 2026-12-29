# 疫情主题社区论坛

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/50332) · [GitHub](https://github.com/ouyangxiaobai/community-forum-ssm) · [Gitee](https://gitee.com/asdfasdasdfe/community-forum-ssm)

论坛按栏目组织文章、公告和留言，同时提供问卷及结果管理。前台与后台 JSP 视图分别在 WEB-INF/view/pc 和 WEB-INF/view/manage。页面中的历史内容只用于界面展示。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 资讯与栏目入口

![资讯与栏目入口](docs/1.png)

### 文章详情

![文章详情](docs/2.png)

### 互动留言

![互动留言](docs/3.png)

### 后台数据统计

![后台数据统计](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 10 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE db_commonweb CHARACTER SET utf8mb4;
USE db_commonweb;
SOURCE schema.sql;
~~~

## 部署应用

使用 JDK 8 和 Maven，编辑 [jdbc.properties](src/main/resources/jdbc.properties) 中的 jdbc.username、jdbc.password 与 jdbc.url。执行 `mvn clean package`，将 target/CommonWeb.war 放入隔离的 Tomcat 8.5 环境并启动。

若 Tomcat 使用 8080 端口，部署上下文设为 `/CommonWeb`，访问 `http://localhost:8080/CommonWeb/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

准备本地管理账号，先创建栏目再发表文章。使用虚构用户留言，核对 article 与 liuyan 中的关联信息，最后在管理端检查统计结果。

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
