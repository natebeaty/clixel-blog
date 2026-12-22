---
title: "Sequel Pro bombing after MySQL update"
date: 2015-11-17
slug: "sequel-pro-bombing-after-mysql-update"
aliases:
  - /post/133429331758/sequel-pro-bombing-after-mysql-update/
---

After a `brew update` and `brew upgrade`, Sequel Pro suddenly stopped connecting to localhost, bombing without much explanation. Several google searches later, I found [this ticket](https://github.com/sequelpro/sequelpro/issues/2302) which mentioned running mysql_upgrade.

It’s possible I missed a homebrew notice about this, as it updated a ton of packages, but this ended up solving the issue:

`mysql_upgrade -u root -p`

Followed by restarting mysql:

`launchctl unload ~/Library/LaunchAgents/homebrew.mxcl.mysql.plist` `launchctl load ~/Library/LaunchAgents/homebrew.mxcl.mysql.plist`
