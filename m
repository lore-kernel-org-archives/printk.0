Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617539;
	b=b/8pI2dwjcYL5ufdI7Rw1MmZOWo9h/klCDBSilXeAMakTtmbw2ibq83GVX2zvWmBK4C/
	 lW+3LWDGn3pkV3IIFYmNTl/jX5Iu66bDbWtNn857S4tUJ5hoaETCTIpcKHhQh2/r82VrO
	 ktHpxNrSgdvtW+j9myL1iBP0DaHQ+qjq2V1QAl8w3zCCRrbN/MAvj31HtkwvgzEFAiMcc
	 FhM/UyTbjPaAaeXOXHgj1fK+dttvLkKC0gx0QnteJ58sBs9tYTcUOzVcHVh8pC3S9cCAz
	 PCKujLxXYT32oowOfXAP5ZFJsA4u0JsgYOBlsYaWPxcWG+vmogiR0MXt0yWLmH806cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ZNv9aRiGKtEKgogIPm4IlJ/XSycURUzbTVL7gcSIvv0=;
	b=whEG30UygXjpBb9rWoa2YwTqP0VLSJIkAgP57Em/4+GN2JzXX7d2eOFGcf7u9UciDOlc
	 obP/bxQrGDAFcZC+P1OxTnoZC3sdg03eDkIi9LnsHD3S/wF96OaTHvnAsRLfO8UweYC/n
	 B3GfgpkvDLijK5Lg+1o05EpnHZq8SwlOnfYjRwTTSxHli1GPJ6143bbPTz2+KPWe2JM4w
	 Vg0M0qr8bpSaNIMJuHzQCXY/dtSUQ189plAQ/9PKiAXJO17VlipROFOABORRNsClHHdV/
	 AfpZ51zInRbCFYzoNxfP8vTBRt2lf2qUHtIYT9KFut+bIy0MfsPgL7l4L+WrbF+pN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WChtVhFk;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE045606A6A3
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE045606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WChtVhFk
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e2ec4b42so14036997b3.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617538; x=1797222338; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZNv9aRiGKtEKgogIPm4IlJ/XSycURUzbTVL7gcSIvv0=;
        b=WChtVhFk2aPLPcTWUbR267nALOxgFkfWR6eIzEbMDnZxiVEMU6OaXSZk3ziRG0zqcH
         22zN6wPwrgRlDo83HhktZTZGI9Hoeqze5+OdMOAFEu88Ljf4LvYB5ykMCvvuSrHNh/+g
         xI5cfqjIy7zwSysUMb9mYqGX4n1aQEh5xchTs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617538; x=1797222338;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZNv9aRiGKtEKgogIPm4IlJ/XSycURUzbTVL7gcSIvv0=;
        b=ywHfgIAHnC4YR72u3VubXqpzlEOKfifFRKAUw9HcJGshgNCJq0CMZx/XrgT17kdP6T
         DSRSun87JRdIlSTJ5flDNoc5TQCwgnVYwJ2Y2XK21nD2lr6qrmSnU9ToonEME35s95zY
         sSTX0lMGVs79vcgPkIVeMuoEyFzQGztzsQsLY/OMiSs8xaS9J/164n1T2EZREnWzQRGk
         Q6CXdg8ThMqPoUvmFmOD1eo1HESsjY5KXrR5gWORL0fggWkIqM6qnUa8/wYWktdiKSCB
         np3Y52KoU6Cacnze/6c1R4Jk607/DQAXnE1R2qNT+lcz5MGxO52cFtjPV1+eZbjFLaVe
         LL2Q==
X-Forwarded-Encrypted: i=1; AL+hErGoO9WJl3R1HGDaec4VFxeWmSMNjyP0W97sfx58lFcWwLF8kNWThSQ6MCnIVbPL0lNMILcoDBI=@lists.linux.dev
X-Gm-Message-State: AB4q+uF5ifSkURhstiDAUSsXHVkKB80emjEYlOEpmvJXf8qTakFxp+YN
	A/ubS7jEEeGUAUmm2cnD3Ung3R9UP4TjYHh4WKjpsbqGIFiw/HhnKU/KLy9bOhlib6s=
X-Gm-Gg: AZFdTZekVkMc3AvGuE/sMUC+DgyR4bO1StTyl+iM4CL77NkMxlUw8oGtNNUPWtibBym
	3QGnqNHaDd7ZJ8KpbnohMN7zkTvv0B0vEj7wVkmHrGhEKIqbWkjDap7LSk1k9rShSqEdKA8dDo9
	vXpSiWbG9FndQqyZW0EMb9Emn0He53BcUyfaiZ7HRjHU+A+9wZ/6q7ABIvrwl3PbqmG5GmA7mqS
	i9/E3rtpSYhA1tdZ21cMqHoR7jLDFwxFmVyPWex+dJkBSdgjno9yCyxm2Z+fUtgWRQqfay5OlQj
	JRZfujlaaOBYnaR4YfAV2NrZBt4nqyF2fqX9eAHsAH5QrkvEbq4HnCS9UgUuNCpiMx9Z6qAP6A6
	hr5AFgE9lhA0QIXXUsEA/1HwP+lSm8m/GsNXQjUxYaeGetbqTQy1DzqDkyiebezYJKbu3pwgH7r
	F2+EJqffUGlskrRTmQuj/JF1JFD49sF3bCrZj0Wa8JSajrFw7tWt8ZHyL8fWS/h80kwDYsTto8f
	zdvX3mZDEpJ8yA6pg2BVBnoiEMJ/uxItvttuSYtNwQKxE1/nJLYTsbvkcfDw5IEgiDvsQTgW0xX
	iYPTG9gY/jnQU7WzhLe7ZcvEG6igCL744bNBg73BZI4hDDzpOK3TS7PolYfJhuJCCA/C/bBbbhT
	t/ruQ3xoirItU4bCuIrJBr2IBfzYBU0VwbFWVZMLiNBwC4ZKcFThz6Kez0+HSaLv8wCK17rM3Q7
	FyT63pNN1eG6ZUVN17gtpRVytBwTb71bSjQhYYB1MnGqymqZg/TD9nBljPARZ/i5LYrrc9s4yh4
	TDrkvrlcORDOZljZ0amrvOIlb5K8SbBGA/LgOzhqs1i
X-Received: by 2002:a05:690c:698c:b0:8b4:c1ef:7a62 with SMTP id 00721157ae682-8b660d910eamr36551007b3.49.1796617537870;
        Sun, 06 Dec 2026 20:25:37 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d769a3sm42224847b3.24.2026.12.06.20.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:36 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:34 -0800
Message-ID: <553fa6fcb90fbff886bcd1351187d48fdccb8ff7.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 15/18] printk: Deconstruct kernel.printk into discrete
 sysctl controls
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

Introduce two new sysctl interfaces for configuring global loglevels:

- kernel.console_loglevel: Sets the global console loglevel, determining
  the minimum priority of messages printed to consoles. Messages with a
  loglevel lower than this value will be printed. It accepts levels 1 to
  8.
- kernel.default_message_loglevel: Sets the default loglevel for
  messages that do not specify an explicit loglevel. It accepts levels 0
  to 7.

Writing a value outside those ranges to either of them fails with
EINVAL.

The kernel.printk sysctl was previously used to set multiple loglevel
parameters simultaneously, but it was confusing and lacked proper
validation. By introducing these dedicated sysctl interfaces, we provide
a clearer and more granular way to configure the loglevels.
printk-basics.rst now shows kernel.console_loglevel where it used to
show kernel.printk and dmesg -n.

A write to kernel.console_loglevel also implicitly re-enables logging to
console, as SYSLOG_ACTION_CONSOLE_LEVEL does. The two now share
syslog_set_console_loglevel(), which sets the loglevel under
syslog_lock, forgets the loglevel which SYSLOG_ACTION_CONSOLE_OFF saved
and undoes its ignore_per_console_loglevel override. Without that, a
loglevel written while console logging is off would be replaced with the
saved one by the next SYSLOG_ACTION_CONSOLE_ON. kernel.printk has that
problem today, and people who move from it to kernel.console_loglevel
would otherwise inherit that tomfoolery. kernel.printk itself is left as
it is here, but will later be deprecated in this series.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Tested-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/sysctl/kernel.rst | 19 +++++-
 Documentation/core-api/printk-basics.rst    | 25 ++------
 kernel/printk/internal.h                    |  1 +
 kernel/printk/printk.c                      | 58 +++++++++++------
 kernel/printk/sysctl.c                      | 70 +++++++++++++++++++++
 5 files changed, 134 insertions(+), 39 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 2f99024f8592..8ee14cef12e4 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1103,6 +1103,22 @@ otherwise the 'doze' mode will be used.
 
 ==============================================================
 
+console_loglevel
+================
+
+Messages with a higher priority than this will be printed to consoles. A
+console can override this with a loglevel of its own, see
+Documentation/admin-guide/per-console-loglevel.rst. See ``man 2 syslog`` for
+more information on the different loglevels.
+
+Like ``dmesg --console-level``, writing this also turns console logging back
+on if it was turned off with ``dmesg --console-off``.
+
+default_message_loglevel
+========================
+
+Messages without an explicit priority will be printed with this priority.
+
 printk
 ======
 
@@ -1111,8 +1127,7 @@ The four values in printk denote: ``console_loglevel``,
 ``default_console_loglevel`` respectively.
 
 These values influence printk() behavior when printing or
-logging error messages. See '``man 2 syslog``' for more info on
-the different loglevels.
+logging error messages.
 
 ======================== =====================================
 console_loglevel         messages with a higher priority than
diff --git a/Documentation/core-api/printk-basics.rst b/Documentation/core-api/printk-basics.rst
index e60c4b686909..16cd596e588e 100644
--- a/Documentation/core-api/printk-basics.rst
+++ b/Documentation/core-api/printk-basics.rst
@@ -69,27 +69,14 @@ check the loglevel for serial consoles::
   $ cat /sys/class/console/ttyS0/effective_loglevel_source
   local
 
-You can check the current global *console_loglevel* with::
+To change the default loglevel for all consoles, simply write the desired level
+to ``/proc/sys/kernel/console_loglevel``. For example::
 
-  $ cat /proc/sys/kernel/printk
-  4        4        1        7
+  # echo 5 > /proc/sys/kernel/console_loglevel
 
-The result shows the *current*, *default*, *minimum* and *boot-time-default* log
-levels.
-
-To change the current console_loglevel simply write the desired level to
-``/proc/sys/kernel/printk``. For example, to print all messages to the console::
-
-  # echo 8 > /proc/sys/kernel/printk
-
-Another way, using ``dmesg``::
-
-  # dmesg -n 5
-
-sets the console_loglevel to print KERN_WARNING (4) or more severe messages to
-console. See ``dmesg(1)`` for more information. Consoles with a per-console
-loglevel set will ignore it unless ``ignore_per_console_loglevel`` is set on
-the kernel command line or at
+This sets the console_loglevel to print KERN_WARNING (4) or more severe
+messages to console. Consoles with a per-console loglevel set will ignore it
+unless ``ignore_per_console_loglevel`` is set on the kernel command line or at
 ``/sys/module/printk/parameters/ignore_per_console_loglevel``.
 
 For more information on per-console loglevels, see
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index aa840e2521c0..f6b905d4fae0 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -23,6 +23,7 @@ enum loglevel_source {
 enum loglevel_source
 console_effective_loglevel_source(int con_level);
 int console_effective_loglevel(int con_level);
+void syslog_set_console_loglevel(int level);
 
 #define con_printk(lvl, con, fmt, ...)				\
 	printk(lvl pr_fmt("%s%sconsole [%s%d] " fmt),		\
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 9c554ad16cca..e66199a56273 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1889,13 +1889,49 @@ static void syslog_clear(void)
 	mutex_unlock(&syslog_lock);
 }
 
+/*
+ * What SYSLOG_ACTION_CONSOLE_OFF saved, for SYSLOG_ACTION_CONSOLE_ON to put
+ * back. saved_console_loglevel is LOGLEVEL_DEFAULT when nothing is saved.
+ * All 3 protected by @syslog_lock.
+ */
+static int saved_console_loglevel = LOGLEVEL_DEFAULT;
+static bool saved_ignore_per_console_loglevel;
+static bool saved_ignore_per_console_loglevel_forced;
+
+/**
+ * syslog_set_console_loglevel - Set the global console loglevel
+ *
+ * @level:	The new loglevel, which the caller has already validated
+ *
+ * This is for an explicit request to change console_loglevel, which comes
+ * either from SYSLOG_ACTION_CONSOLE_LEVEL or a write to the
+ * kernel.console_loglevel sysctl. Such a request implicitly re-enables logging
+ * to console, so the state which SYSLOG_ACTION_CONSOLE_OFF saved is dropped.
+ * Otherwise a later SYSLOG_ACTION_CONSOLE_ON would put the old loglevel back
+ * over @level.
+ */
+void syslog_set_console_loglevel(int level)
+{
+	mutex_lock(&syslog_lock);
+	console_loglevel = level;
+	/*
+	 * If SYSLOG_ACTION_CONSOLE_OFF forced ignore_per_console_loglevel,
+	 * restore the previous setting so per-console loglevels continue
+	 * to work after administrators re-enable logging this way.
+	 */
+	if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
+		if (saved_ignore_per_console_loglevel_forced)
+			ignore_per_console_loglevel = saved_ignore_per_console_loglevel;
+		saved_console_loglevel = LOGLEVEL_DEFAULT;
+		saved_ignore_per_console_loglevel_forced = false;
+	}
+	mutex_unlock(&syslog_lock);
+}
+
 int do_syslog(int type, char __user *buf, int len, int source)
 {
 	struct printk_info info;
 	bool clear = false;
-	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
-	static bool saved_ignore_per_console_loglevel;
-	static bool saved_ignore_per_console_loglevel_forced;
 	int error;
 
 	error = check_syslog_permissions(type, source);
@@ -1981,21 +2017,7 @@ int do_syslog(int type, char __user *buf, int len, int source)
 		if (new_level < minimum_console_loglevel)
 			new_level = minimum_console_loglevel;
 
-		mutex_lock(&syslog_lock);
-		console_loglevel = new_level;
-		/*
-		 * If SYSLOG_ACTION_CONSOLE_OFF forced ignore_per_console_loglevel,
-		 * restore the previous setting so per-console loglevels continue
-		 * to work after administrators re-enable logging via syslog().
-		 */
-		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
-			if (saved_ignore_per_console_loglevel_forced)
-				ignore_per_console_loglevel = saved_ignore_per_console_loglevel;
-			/* Implicitly re-enable logging to console */
-			saved_console_loglevel = LOGLEVEL_DEFAULT;
-			saved_ignore_per_console_loglevel_forced = false;
-		}
-		mutex_unlock(&syslog_lock);
+		syslog_set_console_loglevel(new_level);
 		break;
 	}
 	/* Number of chars in the log buffer */
diff --git a/kernel/printk/sysctl.c b/kernel/printk/sysctl.c
index f15732e93c2e..7eee3715d75d 100644
--- a/kernel/printk/sysctl.c
+++ b/kernel/printk/sysctl.c
@@ -10,6 +10,9 @@
 
 static const int ten_thousand = 10000;
 
+static int min_msg_loglevel = LOGLEVEL_EMERG;
+static int max_msg_loglevel = LOGLEVEL_DEBUG;
+
 static int proc_dointvec_minmax_sysadmin(const struct ctl_table *table, int write,
 				void *buffer, size_t *lenp, loff_t *ppos)
 {
@@ -19,6 +22,57 @@ static int proc_dointvec_minmax_sysadmin(const struct ctl_table *table, int writ
 	return proc_dointvec_minmax(table, write, buffer, lenp, ppos);
 }
 
+static int console_loglevel_u2k_conv(const bool *negp, const ulong *u_ptr,
+				     int *k_ptr)
+{
+	int level, ret;
+
+	ret = proc_int_u2k_conv_uop(u_ptr, &level, negp, NULL);
+	if (ret)
+		return ret;
+
+	if (level != console_clamp_loglevel(level))
+		return -ERANGE;
+
+	/*
+	 * Honour the administrator-configured minimum console
+	 * loglevel (third element of kernel.printk), so that once the
+	 * floor is raised we do not let this sysctl silently bypass it.
+	 * A value below the floor is raised to it, as
+	 * SYSLOG_ACTION_CONSOLE_LEVEL does. The sysfs loglevel file
+	 * rejects such a value with -ERANGE instead.
+	 */
+	if (minimum_console_loglevel > CONSOLE_LOGLEVEL_MIN &&
+	    level < minimum_console_loglevel)
+		level = minimum_console_loglevel;
+
+	syslog_set_console_loglevel(level);
+
+	return 0;
+}
+
+static int console_loglevel_k2u_conv(bool *negp, ulong *u_ptr, const int *k_ptr)
+{
+	return proc_int_k2u_conv_kop(u_ptr, k_ptr, negp, NULL);
+}
+
+static int do_proc_int_conv_console_loglevel(bool *negp, ulong *u_ptr,
+					     int *k_ptr, int dir,
+					     const struct ctl_table *table)
+{
+	return proc_int_conv(negp, u_ptr, k_ptr, dir, table, false,
+			     console_loglevel_u2k_conv,
+			     console_loglevel_k2u_conv);
+}
+
+static int proc_dointvec_console_loglevel(const struct ctl_table *table,
+					  int dir, void *buffer, size_t *lenp,
+					  loff_t *ppos)
+{
+	return proc_dointvec_conv(table, dir, buffer, lenp, ppos,
+				  do_proc_int_conv_console_loglevel);
+}
+
 static const struct ctl_table printk_sysctls[] = {
 	{
 		.procname	= "printk",
@@ -75,6 +129,22 @@ static const struct ctl_table printk_sysctls[] = {
 		.extra1		= SYSCTL_ZERO,
 		.extra2		= SYSCTL_TWO,
 	},
+	{
+		.procname	= "console_loglevel",
+		.data		= &console_loglevel,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec_console_loglevel,
+	},
+	{
+		.procname	= "default_message_loglevel",
+		.data		= &default_message_loglevel,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec_minmax,
+		.extra1		= &min_msg_loglevel,
+		.extra2		= &max_msg_loglevel,
+	},
 };
 
 void __init printk_sysctl_init(void)
-- 
2.56.1

