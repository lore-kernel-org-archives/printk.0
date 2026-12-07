Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617543;
	b=oSLahX0vQd+vCm6TW37LgRv3ppLv6Bpp+JeLOefGvaIIKKL5mReiF2wlfRCQxBkiCrRE
	 zXVakWbJjjIUIxhqP1g1MJpGjcOUKFtmkwPl2ATVYwg40+/nfRk0iBHVrguskYlJejbFS
	 y2UryeqBfeidtdrkjWI4SkWr4UfcEYs9yW8xWh0TanPBvtuUrjwNTI+3sIyihqBOnozJy
	 IsA65fzFFZWKT39pmT7ZDK9Dz4f/eI9nPn2fB++wC+YkzSwoHcKOQG60cYbm3T2TDI7s6
	 P9LIbzkJO96G0BNFxswrhmxgg4QJShSrFtccCdNqv+b9bvtKtdTOYc3cncSqKxNbD6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=PzJYWKjexzHtKu/THSSsRcgUZ+2kybWg8pOQrMv25hk=;
	b=Xi4BfrF/7beqjFsfP+0g6IotBDM7VrtrJASKcLCj98U6z+hOsejqCIlDkLHKsIuOn433
	 wd3wuBcd0iDmKsqqeyPMghv3NATvqFpViD/4bZlQYUI4jDVbHijk3MUc/6t+cIlN2dqLY
	 nUvND2HJ5feSHCnlRnjrX76hGTH0uKt8z4jNUKwq6PmtIEoab3UC/gej5I9eFJI8nLTJT
	 O9umMv47kB3kim1M9sXeCHfj18XxUS9Yn2GM1HzZ0pZzApeXryeZ580N+R0oBfKwhW9pP
	 eedbnODvGfyq2LJV7BCKJIB4uQzalnrrA9NOvuEULwLAcvqepe5LA5ZeTQ92knWYoEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="rqKkGT4/";
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FC3606A6BD
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FC3606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rqKkGT4/
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b360828905so24125177b3.2
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617542; x=1797222342; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PzJYWKjexzHtKu/THSSsRcgUZ+2kybWg8pOQrMv25hk=;
        b=rqKkGT4/J6AzhMHCCwOjOwYSqspn3AukYkZBjQLPE5VveuVKke5ztJCpIGGZJYeRb7
         Dy2nZbzGOcg4ud1g/1AWbmDFqKIC707S15/m569sPvGpASEvi+bX0kJhkiD54WcSV3Nv
         Rn9aXZNMtHVRQ3QzABGxcTL383YppiJ2o/nf8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617542; x=1797222342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PzJYWKjexzHtKu/THSSsRcgUZ+2kybWg8pOQrMv25hk=;
        b=g8D9GgH4h//LVWXYLafocAuyHw6jGVL86pEMx3pDECHVwRZ2pi5lCx2FcLBfO1yKdm
         uhYgxkvIcOrfk2uO801XUDStYZnF+UZAwoF+Fgn62YNkQ/wWD4jwUy7WaSNNKGk2iE1f
         NIDqp5sE++0PpAN0xwmLwggOSgsLZZtquny1uQicbmtw4CyfYApePHaHtCAhclP1qpFv
         X9NgAfjK21ckKlqIOTk3om/ec4b+CMRMP2A83BwSpU6F5OahelYlGeHckBmgHUX9/RCj
         lDsG/8NuwpYXEOnaHp+ZEMllvvOaokpQgl4WKrUiO7+egBAo+psXVXofw6+OuvOFEtVe
         2lqQ==
X-Forwarded-Encrypted: i=1; AL+hErHAeVlAICL8PhYMTp8HhStqldag3ZxZYkFj9mYIrSxcUKvfjUMjKaNE2aTRvUfkST3mHg02I7g=@lists.linux.dev
X-Gm-Message-State: AB4q+uHrINrYRn1qx377NawLtPOoz0izL5HGGiMYeVyUhoAeKI1GGRqb
	kVtG8pHVYV4yTrIrjH23R9yW91XdphCEW4AOsO+S4YYkuxLf3cch+Cd1Epmo25afCuo=
X-Gm-Gg: AZFdTZdIuJbknxZFWusfTYLaZrpIJ5JvhT0X7+6BF4Abq3Ycmr4WnypmqwoT6FfArae
	qFV8ZmMoU05HBiwPT0crKGGyCd3AAZtmDzD47EWCThfA9jJY0Dpx7p+Qj/VV6iLk3WLe28cgcc3
	TtJg6sdgbAviKE1VFIx7EwrBfDqkjElQwcSZqdcNNm5wPMlRdnUXCTVqapP90hXhwvB/17bY1OU
	Bt/uFdlD/0txpaALSeWu9BF6bCoCwEJIDTQbrFEdB6diaEu00XFuZOPbVe9Qhf0TMeL57Gtk87q
	7GoM5vlLS5OKlqWKIVD30iU1VOrB78TE3mWzTp41/hkOQEwD5Qi/veNAPyZK+H1ePJ5p+dfUnNG
	6/TrmHO0GPahnywk027Bt7TIYtIqRF9BNu+y6Yr8oFODB1LjEdX2cVFGgP8mUWaM9rmeyRBCKwP
	UtXpqA5t9g+WBJkh2ZzmYGZbYErJOS8k9mWYbLb2/5HVHiYaJxxElGqlpo95JDyS+G3huai5nyL
	hrNNnmH+HoAkprG2iGHonu2GbqCy0n4qe3s7sRkj6lzT0m8ZhQf+YDya+VDnkaS2NNHjr0g0dVI
	YQElPJvDOXk9GKic7R/6ajf8CNycZuuy+i7M4TItvkwr8MhDZeEDwC5ydEgMhxBQUAD/uzqkSA/
	7QzkiWJriDGE7BwRjOI/F4m8OU0vubqNm+2yLS0jsOQO7JE1jCNXzr7H7LqdH2hVXHlmIBD3+r4
	1hvKFpTvAeQiUvIYtv7BA7RUofj6wacKFih3PrFslZV6SYGyagHGfG1+g5m6/mYgOo/GLUrH5IR
	ch1maWNwxWrWH2OM6Rba6A=
X-Received: by 2002:a05:690c:61c4:b0:8b4:dccd:6ddb with SMTP id 00721157ae682-8b66066fadamr30288197b3.50.1796617541746;
        Sun, 06 Dec 2026 20:25:41 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1bc00sm4096213d50.16.2026.12.06.20.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:41 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:39 -0800
Message-ID: <a538db0187d55b9eb1ade705123ec8e27b6e1e6c.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 18/18] printk: Purge default_console_loglevel
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

default_console_loglevel (then DEFAULT_LOGLEVEL) was created in Linux
0.99.13 (September 1993) to power what we now call
SYSLOG_ACTION_CONSOLE_{ON,OFF}. It was originally hardcoded to 7.

In Linux 2.1.32 (1997), Chris Horn made it configurable by sysctl
through kernel.printk.

Its demise came about in July 2009 in commit 1aaad49e856c ("printk:
Restore previous console_loglevel when re-enabling logging"), which
replaces default_console_loglevel with the previously used
console_loglevel. However, the documentation was never updated, and we
still kept on telling users that this sets the default value for
console_loglevel, even though this hasn't been true for over 15 years.

Purge both the documentation and all remaining references to
default_console_loglevel. Its slot in console_printk[] stays as an
unused entry, so kernel.printk keeps its four fields. That slot used to
read CONSOLE_LOGLEVEL_DEFAULT (typically 7) and now reads 0, so the
fourth field of /proc/sys/kernel/printk changes from 7 to 0. That is
deliberate, as nothing in the kernel reads it any more.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/sysctl/kernel.rst | 5 ++---
 include/linux/printk.h                      | 1 -
 kernel/printk/printk.c                      | 2 +-
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 8e5889c89f47..8b58d5ecca46 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1128,8 +1128,8 @@ This sysctl is deprecated and will be removed in future. Please consider using
 here.
 
 The four values in printk denote: ``console_loglevel``,
-``default_message_loglevel``, ``minimum_console_loglevel`` and
-``default_console_loglevel`` respectively.
+``default_message_loglevel``, ``minimum_console_loglevel`` and an unused legacy
+value respectively.
 
 These values influence printk() behavior when printing or
 logging error messages.
@@ -1141,7 +1141,6 @@ default_message_loglevel messages without an explicit priority
                          will be printed with this priority
 minimum_console_loglevel minimum (highest) value to which
                          console_loglevel can be set
-default_console_loglevel default value for console_loglevel
 ======================== =====================================
 
 
diff --git a/include/linux/printk.h b/include/linux/printk.h
index 7a84815974e8..de231178f142 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -72,7 +72,6 @@ extern int console_printk[];
 #define console_loglevel (console_printk[0])
 #define default_message_loglevel (console_printk[1])
 #define minimum_console_loglevel (console_printk[2])
-#define default_console_loglevel (console_printk[3])
 
 extern void console_verbose(void);
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index e66199a56273..7e3412995308 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -66,7 +66,7 @@ int console_printk[4] = {
 	CONSOLE_LOGLEVEL_DEFAULT,	/* console_loglevel */
 	MESSAGE_LOGLEVEL_DEFAULT,	/* default_message_loglevel */
 	CONSOLE_LOGLEVEL_MIN,		/* minimum_console_loglevel */
-	CONSOLE_LOGLEVEL_DEFAULT,	/* default_console_loglevel */
+	/* legacy default console loglevel, unused */
 };
 EXPORT_SYMBOL_GPL(console_printk);
 
-- 
2.56.1

