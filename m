Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617542;
	b=XZm7d0NgOPAovNZRVqwsr7vyKJwESphBkcsvOAcf7nu2GPb2GrHroEDTv87m/AdChgSp
	 KJScbKX5lLDSaoJD9vA1GH7mFkL8wndtXvN575MRUFQv2uewQS2svEShQo/9Fzav3j9nC
	 h9g87a8gIJ4x3pfYEvUTKSjm1CWNDl2jrb6Plk9uMIBpfltJSA+O1LUKCVH73jvJhuKNh
	 dXhtTkGHuS5OmbjyDdaBjbZuZ7GgNyGza5UdYhOUoFjQdLYdY2kfZ1IZtsTEnyRtobpCI
	 HsYuJLjaAyXvH/V54vgktFLDmqWkDuL7BXxFPRyfVEQnf39C1m75MDqtNqnTrgUc5EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Fed4ICLQQs1Gyau0Eyf7+Dykn3VGAK2H13hSwxd0KKQ=;
	b=kMamkbWbJ/JTXC+7IGyfKAzSDXpTc+rKarf8a7iVQI4X7H5CV44gkfFLDvWnzUl4h9fb
	 DPWq7k1Sg66jeoTt/tXaYVuXoSzQLVtCOWARKMnCUIB1VVV8sR3NLU5qYR0HNVlE4Qbct
	 RpGQJh9lvP+Atxpx/R+OrvZmPXq3dnr/nucFHJLIiAvkvtH+HVli1nvsFwfMpFnUY9UTS
	 Nhiys7UraAsIDxD2ewEclWJkkEtckD47TeUjWbW+1baR57dAU9Aw42K0qVJ/XS8NIU6xM
	 qh6A7jtaW24EDJsjkDEtYeG5Q8i3vLihgeE/kBer6dzaf7N5Oy+YD1N0tQaqcBNLbCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RqO6bsZ0;
	arc=none smtp.remote-ip=209.85.128.193
Received: from mail-yw1-f193.google.com (mail-yw1-f193.google.com [209.85.128.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DA0606A6BF
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DA0606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RqO6bsZ0
Received: by mail-yw1-f193.google.com with SMTP id 00721157ae682-8b4fb5d96b3so37399457b3.1
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617540; x=1797222340; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fed4ICLQQs1Gyau0Eyf7+Dykn3VGAK2H13hSwxd0KKQ=;
        b=RqO6bsZ0ii6jOrgv2NsWmD1I+oFJJVF5HU3GVFMwXpcajlHEmES2A/LheQJDOfJXk/
         OQA1oRpJ/CWRj32Yv/FmHU70zrnxn/3vYnTBK9YFCkFbvEgzpV4IVV9HZ332Mm1Qzsiv
         pRXKD1Amk91MQxKyzKMfcSfTlPlSIIfZf2af4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617540; x=1797222340;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fed4ICLQQs1Gyau0Eyf7+Dykn3VGAK2H13hSwxd0KKQ=;
        b=2csY2/bgouyT90iHTqXnCqrewiM82jbXvYnte9BG86/F8IKBY+N+mhuIW00Yn+OzAR
         qdhcUq+vFra3I2prcK3e2Fv5I7S/nN2Xajzubnj2HfD75R8IiFlk3Inh1cBZS5ILOEaa
         XRNKkMkEcVhoPOErrS4zvq1gPleRMdYRE/Oay38OUSAHX7bsFAd+RCKVHZFIaNjZ9R6L
         8/2ZOGXs18BQh6y1RJHFUUnVgqpV3PZSp3PeVIXCMsQW/hCi90BaIrodxlE75uSbFTgf
         7xIaK1ECk1KK28HYwkC+W73qplvQjPOO68BU83z+P9Br2UlaLVeZhK7Fd5uBNFYBWqL1
         HHzg==
X-Forwarded-Encrypted: i=1; AL+hErHqF5dMU1JHQLXRSPBpUigVQFdgYXAQkbiMzJ0GI+v5pcY337RUA/u76SXVYMuG/Wt9GB4A1SY=@lists.linux.dev
X-Gm-Message-State: AB4q+uF/NyywVANGfAQEgWvBM9WOdmiALsBdVfUWv2svXrnwxMA1RvHK
	HI/V4MwhD9KG7qcbx7PpOri3HF+kOVmmCf9qY8h3qrK6CSR+Fe+TnMGpjip3uScqmB8=
X-Gm-Gg: AZFdTZdC3nfP8mfFDOZMGBaS88hbzyk5ybssvbylkgVvwYgC30wzjDIcY/aQRhU1qh2
	LCXMwvrYjqmgP0tpJwZCdRAAGLbbiexJ0ubBQ4XiVvYyRoc1znUYDW9ga7Tr5Lmfo+pxN0J+uDy
	Mkj0LG9INgXaVXwda+uNMMaCN5qu3+SwJDVr01cTe6cn1N1li/XdJ1iyLO0NhGBY6074+lgy2v9
	AtH/Z7LAe/7oYFMXdzC1rcU6pNIPjfUrOftu4MPPyAB5/WMx8TTkRyhBXYqBSyLX+QtLxJC6zW0
	bpXZGv6nGKqGUIZ+LgpZkvb0Tjc+GDm0PHm3EngmTPUEYePcY5uc4pKA+P2Vg1g6lOuj+4TTS/7
	iinV0PDA48OZEqaN7JDF7LfmbuxS6xkeYUM0rfREJL0pQE/noRPdfyMkZuRbYYVDaOku6UzWcC4
	Udz79J6hUkWHMVDRf3KV+XbijMdOVHOUCVQySDHwOFL8XlBqzgmG8vjMY7Gre0SSDlB6usOpMNk
	McfCW4fSgxYCXfUlwf1Lov2g29UtpvPzME+pLRp4D9RM+xXTOtbrZfEqroho1+TC2Mo36yo8ln/
	2V2pSyBJFyXz9fqAOPkCWVnVcihaZ2WBn9bdpJyFBjuiRzS9vk5yhfW7qt7NyaaQqSn5onqhy1V
	xdYIRQptq4aK0CbjuqgqN7kI/wJreJx6QKFKPb+I7EV03Jr1ztz62BfFbaAxnetmsj0tRkEbFks
	h5B1GP2o8+VlnRIrlhydnvNDI/F/Sl/aJ+fySAUk4lLxvmusJWr43dJRrpNBGRZA8H3z5OrxI+/
	Ll64NvPctYVB2GJNlNRKn8z
X-Received: by 2002:a05:690c:ec4:b0:8b4:cc06:285c with SMTP id 00721157ae682-8b5f5d4643bmr55821637b3.19.1796617540474;
        Sun, 06 Dec 2026 20:25:40 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d567b0sm41478207b3.20.2026.12.06.20.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:39 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:37 -0800
Message-ID: <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl interface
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

The kernel.printk sysctl interface is deprecated in favour of more
granular and clearer sysctl interfaces for controlling loglevels, namely
kernel.console_loglevel and kernel.default_message_loglevel.

kernel.printk has a number of fairly significant usability problems:

- It takes four values in a specific order, which is not intuitive, and
  even people working on printk sometimes need to look up that order.
- There is no validation on the input values, so users can set them to
  invalid or nonsensical values without receiving any errors or
  warnings. This can lead to unpredictable behaviour.
- One of the four values, default_console_loglevel, is not used in the
  kernel (a later patch purges it), making it redundant and potentially
  confusing.

Reading or setting kernel.printk now calls
proc_dointvec_printk_deprecated, which emits a pr_warn the first time
that happens. The warning informs users about the deprecation and
suggests using the new sysctl interfaces instead.

The third value, minimum_console_loglevel, intentionally has no
replacement. Following review [0] there is no sysctl for it, as it looks
like it was meant to be a built-in value and few people know what it
does. In future it will simply... go away.

Link: https://lore.kernel.org/r/YtarBVizQ0ImCKeP@alley [0]
Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/per-console-loglevel.rst |  9 +++++++++
 Documentation/admin-guide/sysctl/kernel.rst        |  5 +++++
 kernel/printk/sysctl.c                             | 10 +++++++++-
 3 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/per-console-loglevel.rst b/Documentation/admin-guide/per-console-loglevel.rst
index 03ed232c4661..733d72e42b55 100644
--- a/Documentation/admin-guide/per-console-loglevel.rst
+++ b/Documentation/admin-guide/per-console-loglevel.rst
@@ -251,4 +251,13 @@ the task dump from ``sysrq-t``, are not filtered by a per-console loglevel
 below the global loglevel. A console with a quiet loglevel of its own still
 gets them, and a console with a higher loglevel uses that level for them.
 
+Deprecated
+~~~~~~~~~~
+
+* ``kernel.printk`` sysctl: this takes four values, setting
+  ``kernel.console_loglevel``, ``kernel.default_message_loglevel``, the minimum
+  console loglevel, and a fourth unused value. The interface is generally
+  considered to be quite confusing, doesn't perform checks on the values given,
+  and is unaware of per-console loglevel semantics.
+
 Chris Down <chris@chrisdown.name>, 30-November-2026
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 8ee14cef12e4..8e5889c89f47 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1122,6 +1122,11 @@ Messages without an explicit priority will be printed with this priority.
 printk
 ======
 
+This sysctl is deprecated and will be removed in future. Please consider using
+``kernel.console_loglevel`` or ``kernel.default_message_loglevel`` instead.
+``minimum_console_loglevel`` has no sysctl of its own, and can only be changed
+here.
+
 The four values in printk denote: ``console_loglevel``,
 ``default_message_loglevel``, ``minimum_console_loglevel`` and
 ``default_console_loglevel`` respectively.
diff --git a/kernel/printk/sysctl.c b/kernel/printk/sysctl.c
index 7eee3715d75d..fddbb8187c72 100644
--- a/kernel/printk/sysctl.c
+++ b/kernel/printk/sysctl.c
@@ -73,13 +73,21 @@ static int proc_dointvec_console_loglevel(const struct ctl_table *table,
 				  do_proc_int_conv_console_loglevel);
 }
 
+static int proc_dointvec_printk_deprecated(const struct ctl_table *table, int dir,
+					   void *buffer, size_t *lenp, loff_t *ppos)
+{
+	pr_warn_once("printk: The kernel.printk sysctl is deprecated. Consider using kernel.console_loglevel or kernel.default_message_loglevel instead.\n");
+
+	return proc_dointvec(table, dir, buffer, lenp, ppos);
+}
+
 static const struct ctl_table printk_sysctls[] = {
 	{
 		.procname	= "printk",
 		.data		= &console_loglevel,
 		.maxlen		= 4*sizeof(int),
 		.mode		= 0644,
-		.proc_handler	= proc_dointvec,
+		.proc_handler	= proc_dointvec_printk_deprecated,
 	},
 	{
 		.procname	= "printk_ratelimit",
-- 
2.56.1

