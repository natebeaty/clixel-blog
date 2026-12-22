---
title: "Getting Image Dimensions For Sublime"
date: 2015-02-21
slug: "getting-image-dimensions-for-sublime"
aliases:
  - /post/111678185328/getting-image-dimensions-for-sublime/
---

Sublime Text doesn’t have any way to get dimensions for an image in the sidebar yet, though a sidebar API may be coming soon.[^simplerintm]

I’ve found myself writing this simple script a few times on various machines, so I thought I’d jot it down:

```
#!/bin/bash

FILENAME=`basename $1`
DIMS=`/usr/local/bin/identify -format "width: %wpx;\nheight: %hpx;" $1`
printf "background: url($FILENAME) no-repeat;\n$DIMS\n" | pbcopy
```

This uses a [Homebrew](http://brew.sh/) installed Imagemagick’s `identify` command to toss CSS-ready width/height into your clipboard. I then set up a custom Tool entry inside the-dusty-albeit-still-my-fav-dual-pane-file-manager [ForkLift](http://www.binarynights.com/forklift/):

![ForkLift Tool prefs](http://i.imgur.com/rJOBfbT.png)

And if you want, you can set a keyboard shortcut also. (Note that you have to close prefs after adding your tool, and then `cmd-,` again to have it show up in the Keyboard Shortcuts pane—one of several minor longstanding bugs I try to ignore.)

![ForkLift Keyboard prefs](http://i.imgur.com/rWMGdCm.png)

Now you can select an image in ForkLift, hit the key command you specified, and then `cmd-shift-v` will paste it into Sublime Text respecting indentation.

Of course you may need to fix the relative path of the image filename. Still somewhat useful until ST3 manages to support this type of functionality from the sidebar.

[^simplerintm]: This is something I miss from TextMate, where you can just drag an image into your code to do this, even in the ancient 1.x releases: ![TextMate FTW](http://i.imgur.com/HLYJ9T4.gif) (Granted, it’s getting the relative image path wrong here anyway! You just can’t win.)
