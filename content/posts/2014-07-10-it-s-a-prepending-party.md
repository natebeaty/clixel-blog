---
title: "It's a Prepending Party"
date: 2014-07-10
slug: "it-s-a-prepending-party"
aliases:
  - /post/91369761638/its-a-prepending-party/
---

I just realized a very powerful and simple feature of [CodeKit](https://codekitapp.com/) that has made my life immensely easier, as well as giving a speed boost to my sites.

You can prepend all the libraries you’re using on a project at the top of your main javascript file like so:

```
// @codekit-prepend "mootools-core-1.5.0.js"
// @codekit-prepend "mootools-more-1.5.0.js"
// @codekit-prepend "shadowbox.js"
// @codekit-prepend "chosen.js"
// @codekit-prepend "slider.js"
```

And then set the output to be Minified + source map (for easier debugging):

![Codekit options for javascript](/images/posts/tumblr_inline_n8ibg3eukY1qzvtrf.png)

And then in your footer you can get all your behavior with one HTTP request:

```
<script src="/js/min/application-ck.js" type="text/javascript"></script>
```

Stupid simple, but for some reason it just hit me that this was possible, and now I use it all the time. I love finding new ways to improve my workflow with CodeKit.

(Underwear drawer notes: yes, I still use [MooTools](http://mootools.net/) on several of my older sites, as well as scrappy ol’ PHP. I have been wooed to jQuery and sexier Ruby + Python methods of coding over the years, but it’s good to keep a wide variety of skills in your tool belt.)
