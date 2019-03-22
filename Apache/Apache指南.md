# apache指南

## 术语

* Apache xxx PMC: project management committee,apache xx项目 项目管理委员会

## jira使用

[jira]

### 自定义jira-issue的过滤条件

jira默认的过滤条件较为有限,如不支持查看自己watched的issue,但强大在于他可以自定义过滤条件,[字段链接][2].我定义了几个过滤条件:

* Watched recently: 查看最近watched的项目(包括assignee自己的项目),Advanced为`watcher in (currentUser()) ORDER BY updated DESC`
* Watched but not assignee: 查看最近watched但是不是assignee自己的项目,这种项目一般不是我跟进但是我感兴趣的,Advanced为`watcher in (currentUser()) AND assignee not in (currentUser()) ORDER BY updated DESC`

## ref

[2]: https://confluence.atlassian.com/jirasoftwareserver076/advanced-searching-941595912.html#Advancedsearching