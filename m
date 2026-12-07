Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617532;
	b=MGhFkewrm/2LQ5aKpzeeAhbFsRF7uilIqjLEqeHR/BTNVqvsQg7bVE7SSw8n/DdnjouC
	 ofaNZSL9OHpoF7Endw/OAaYyLEGs4t0ZsRDrgtiO8ZhZywXtjmSf0dCnMPMYz0pU8228L
	 Db1LX9Lw546os8mHHQkkTYg/g3Em6wub2gX6hNObOmnz5TGISAZNYU1pfNEnkv3XpdP5Q
	 n7Q7J6U1gL3bpcPrS/BFjNuZJzTPp3fZUEAftTt4YtKyk4r15Kt/aoXK4+0BZJHQaDNdY
	 iRYJNA11h6beCwhHPImu5g+mcRznNBX3V81qGTJrorRCLHyF9zznPctF38iOxtksW1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WzhS/KHpWuvD6BgJ92If2nw2OVfY/DHAudcQwCM5o+g=;
	b=RH1xF0oBapQDfzhNqhul5XN70FR8AIk9XlNvyw28bXrSAz4T7OT7gbwZTF6j8zArWC5j
	 3iIvApRk4H9+EE1LA0CrXmrkE2EVC6mz/C1hpovLHKhl5jzUdTukKctEgRzTLshn4aJ2R
	 ZkmoEuUMChjovvAC2r/gljPa4jpQYZKX+G3Z+pdrbVt2z6Z4pwB1krMbpQ5U6U8XRrh+T
	 dgGP4R6kifUAv2g6bfeqIV7drKkmIfsN763DvvUaL3ERXh8FizbdOHyiInXckxaH0+3a7
	 9tkQKAki8OI5KxU8ZA+rBJeQDNtvjskqe+Qw7s2HRLluvGpBMBA0KmHrtONlRj7B19Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="RwP/GkHi";
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DC5606A68A
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3DC5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RwP/GkHi
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dc7eb1442so2444407d50.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617531; x=1797222331; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WzhS/KHpWuvD6BgJ92If2nw2OVfY/DHAudcQwCM5o+g=;
        b=RwP/GkHiY2gxgPaCE4zWL6QydosVf5a11i+rg7neqaxtVz6kDgaqTXq2JBUC37l2ZK
         cnvhqBkjaHS3Oc8fCLZAzrPGn89QAI1xPZOOYmjScjHrgL+QtatHRcFWbkKbJRkTSvIN
         d3zPOlIZHcI8Xms72B58pTVSMYjbnjmzP05SQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617531; x=1797222331;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WzhS/KHpWuvD6BgJ92If2nw2OVfY/DHAudcQwCM5o+g=;
        b=ccdjmOCTZ0vm51aMXUplMJN3DYXdyoAqwklGFl23FR2rad0b4ErTNIdpC3l3Xjcejp
         ZyaGRIyZPYbSbFzkKc/k2Ve6D7fANVqPmH/08v3jjLV938XEzE5fwFb1AyHi+IsBeOBi
         NUpaYqjFP1AcFEuV35LLikccDQXAcPb0YFnjc0z8Rfpco+iRIXdtwagckQMR2sOCBp/L
         YsQ9kw0LPFLTAIc6vR/6hVJJhgNESjQKkAGGERTF8birNrVQxtlH/6oMGBbTscAUyooF
         FLtPCZ9hcieIpVpZMOhCzcgxMvpxVrMpg4t1v3/hM8DGzKkwY9lJGxv75sbS09xVrbjS
         ZUoQ==
X-Forwarded-Encrypted: i=1; AL+hErHOIqf7zJGgJdCl2D6koyUFmUcHJu7qkujYwMWv2vcSRpGp7KnXz8xY75ZtCBcPafwASexNpsI=@lists.linux.dev
X-Gm-Message-State: AB4q+uH8k1kAy/2nrtsR8+LX/dJQOAc1gx880e4lsb8OBl6YnyQlwmSv
	BOTIH6zdVKb9hj/HcEB8fP1hfnxFuCwS7KQfJ9fkQwY0MUGXZiqlzcxEhAwyOhh4lxY=
X-Gm-Gg: AZFdTZeAXK26FdDpaGFRFy2a0FTefh4SQOhCftyLeMcfwEfM1ciBE2cogoae2Qs6GMP
	9vuJ7Tin8/+wcUeHnYC9EVJR3rD4j6dloUKkkUsft6GZHBlNo/x1Gu5hCRWbg1m8zH86IjIeD7S
	iA/nGRBckcMFCZpALXJZQVYhCjVY7ds/PocqM1JwFWGB0UAf6TVV7YxuLHiV9LZEfDo7Te4kA6M
	AKBwrdiz6Wc9UyD4pSGwxjptojMUpzTVxyaKNq4cF/7C/5INhGTggHKaDbwpGDquomvD2wOixa2
	uPLRrVe+mh3TIeGEvAcP7SFik8OWqphnJx39KpU44J61JNp3GJbdSt097nQsesG+TrHJNaAsxMK
	qpuuZ8kjtI8ktNAnjwsccNVTFidiSm6PyTqZLlSGe2QlDvoszNqJI9i7GG2sJDJK+fVnkPP8HD3
	yJIUVi8ISduxkY+My313KaV6BFYI/KP2PsQnjfuea/oSX57+rCpg2waRDB8eyv8TvgjFnNOzrgi
	dr9kTDks9zncrOSgTrbwoMBpZ5XWCCFfUYw+qtTANXtcbehS78eIq6zUf9mYK4TsmT0fWX6mgS+
	/FcngQViKQcNjw7FmBtv5hzOkcmg25oFlxV3dgkgcvPeuSKERRF5GZvTbgEOahPy8gMsHYbo0jb
	qfBcwDkl7KGkAYVF0hbZpe8OWuNVRnGkJ6F61G1wF913oB74ewGRyuilhMPwwu1DBN7wZKGdkDg
	CtzPc6zMhzrUgYdW5D9YwYmChxPP0M3Ieh8qCCTmvTV3IzZcdN5zi/zy3/pnD/8gSHw1yoUOfs0
	A7Wp+q0MepZrEIN14hWSpw=
X-Received: by 2002:a05:690e:12c3:b0:67d:ba77:6ef8 with SMTP id 956f58d0204a3-67f6ec9d71cmr5066317d50.43.1796617531035;
        Sun, 06 Dec 2026 20:25:31 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be022f9sm4026718d50.1.2026.12.06.20.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:30 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:27 -0800
Message-ID: <4fcacd1943ad43804431241c50d816f1596fc8c6.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 12/18] printk: console: Introduce sysfs interface for
 per-console loglevels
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

Add the per-console loglevel attributes to the class device which each
console has in /sys/class/console/. This is the main interface through
which we expect users to configure per-console loglevels.

Each console's directory (for example, /sys/class/console/ttyS0/) now
contains the following attributes:

- effective_loglevel (ro): The effective loglevel for the console after
  considering all loglevel authorities (e.g., global loglevel,
  per-console loglevel).
- effective_loglevel_source (ro): The source of the effective loglevel
  (e.g., local, global, ignore_loglevel).
- loglevel (rw): The per-console loglevel. Writing a value between 1
  (KERN_ALERT) and 8 (KERN_DEBUG + 1) sets the per-console loglevel.
  Writing -1 disables the per-console loglevel. A value below
  minimum_console_loglevel is rejected with ERANGE. That is only checked
  at the time of the write, so a level which was accepted stays as it is
  if the minimum is raised afterwards.

register_console() now also turns a level of 0 into LOGLEVEL_DEFAULT. A
console which was never given a level still has the 0 it was defined
with, and without this its loglevel file would show 0, which is
inconsistent with what we accept being written to the file in the first
place.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-class-console |  58 +++++-
 Documentation/core-api/printk-basics.rst      |  24 ++-
 Documentation/networking/netconsole.rst       |  15 ++
 kernel/printk/internal.h                      |   2 +
 kernel/printk/printk.c                        |  28 +++
 kernel/printk/sysfs.c                         | 168 ++++++++++++++++++
 6 files changed, 287 insertions(+), 8 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-console b/Documentation/ABI/testing/sysfs-class-console
index 81595a2152dd..861ece7a8dd6 100644
--- a/Documentation/ABI/testing/sysfs-class-console
+++ b/Documentation/ABI/testing/sysfs-class-console
@@ -1,6 +1,58 @@
 What:		/sys/class/console/
 Date:		November 2026
 Contact:	Chris Down <chris@chrisdown.name>
-Description:	Interface for viewing and setting per-console attributes. Each
-		registered console has a directory here, named after the
-		console and its index (for example, ttyS0).
+Description:	Interface for viewing and setting per-console attributes, like
+		the per-console loglevel. Each registered console has a
+		directory here, named after the console and its index (for
+		example, ttyS0). For a high-level document describing the
+		motivations for this interface and related non-sysfs controls,
+		see Documentation/admin-guide/per-console-loglevel.rst.
+
+What:		/sys/class/console/<C>/effective_loglevel
+Date:		November 2026
+Contact:	Chris Down <chris@chrisdown.name>
+Description:	Read only (0444, world readable). The currently effective
+		loglevel for this console. All messages emitted with a loglevel
+		below the effective value will be emitted to the console.
+
+What:		/sys/class/console/<C>/effective_loglevel_source
+Date:		November 2026
+Contact:	Chris Down <chris@chrisdown.name>
+Description:	Read only (0444, world readable). The currently effective
+		loglevel source for this console -- for example, whether it was
+		set globally, or whether it was set locally for this console.
+
+		Possible values are:
+			=============== ============================================
+			local           The loglevel comes from the console's
+			                per-console loglevel setting.
+			global          The loglevel comes from the global
+			                console_loglevel.
+			ignore_loglevel Both the per-console loglevel and global
+			                loglevel are ignored as ignore_loglevel is
+			                set, on the kernel command line or in
+			                /sys/module/printk/parameters/.
+			=============== ============================================
+
+What:		/sys/class/console/<C>/loglevel
+Date:		November 2026
+Contact:	Chris Down <chris@chrisdown.name>
+Description:	Read write (0644, root read/write, user read). The current
+		per-console loglevel, which will take effect if not overridden
+		by other non-sysfs controls (see
+		Documentation/admin-guide/per-console-loglevel.rst).
+
+		Valid values:
+			1-8:  LOGLEVEL_ALERT (1) to LOGLEVEL_DEBUG + 1 (8)
+			-1:   Use global console_loglevel (default)
+			0:    Explicitly rejected (KERN_EMERG not allowed)
+
+		Error codes:
+			EINVAL: Non-numeric input
+			ERANGE: Value out of valid range (< 1 or > 8, excluding -1)
+			ERANGE: Value is 0 (KERN_EMERG not allowed for per-console)
+			ERANGE: Value below minimum_console_loglevel when written
+
+		The special value -1 disables the per-console loglevel, making
+		the console use the global loglevel instead.
+
diff --git a/Documentation/core-api/printk-basics.rst b/Documentation/core-api/printk-basics.rst
index 48eaff0ce44c..e60c4b686909 100644
--- a/Documentation/core-api/printk-basics.rst
+++ b/Documentation/core-api/printk-basics.rst
@@ -54,14 +54,22 @@ string, the log level is not a separate argument). The available log levels are:
 
 The log level specifies the importance of a message. The kernel decides whether
 to show the message immediately (printing it to the current console) depending
-on its log level and the current *console_loglevel* (a kernel variable). If the
-message priority is higher (lower log level value) than the *console_loglevel*
-the message will be printed to the console.
+on its log level and the current global *console_loglevel* or local per-console
+loglevel (kernel variables). If the message priority is higher (lower log level
+value) than the effective loglevel the message will be printed to the console.
 
 If the log level is omitted, the message is printed with ``KERN_DEFAULT``
 level.
 
-You can check the current *console_loglevel* with::
+You can check the current console's loglevel -- for example if you want to
+check the loglevel for serial consoles::
+
+  $ cat /sys/class/console/ttyS0/effective_loglevel
+  6
+  $ cat /sys/class/console/ttyS0/effective_loglevel_source
+  local
+
+You can check the current global *console_loglevel* with::
 
   $ cat /proc/sys/kernel/printk
   4        4        1        7
@@ -79,7 +87,13 @@ Another way, using ``dmesg``::
   # dmesg -n 5
 
 sets the console_loglevel to print KERN_WARNING (4) or more severe messages to
-console. See ``dmesg(1)`` for more information.
+console. See ``dmesg(1)`` for more information. Consoles with a per-console
+loglevel set will ignore it unless ``ignore_per_console_loglevel`` is set on
+the kernel command line or at
+``/sys/module/printk/parameters/ignore_per_console_loglevel``.
+
+For more information on per-console loglevels, see
+Documentation/admin-guide/per-console-loglevel.rst.
 
 As an alternative to printk() you can use the ``pr_*()`` aliases for
 logging. This family of macros embed the log level in the macro names. For
diff --git a/Documentation/networking/netconsole.rst b/Documentation/networking/netconsole.rst
index 694bca4803d5..a9187a718e1c 100644
--- a/Documentation/networking/netconsole.rst
+++ b/Documentation/networking/netconsole.rst
@@ -75,6 +75,21 @@ Built-in netconsole starts immediately after the TCP stack is
 initialized and attempts to bring up the supplied dev at the supplied
 address.
 
+You can also set a loglevel at runtime. Each netconsole target has its
+own console, and its directory in /sys/class/console/ has the same name
+as the console in /proc/consoles. For a target called foo which was
+created through configfs, that is netcons_foo0::
+
+  $ ls -l /sys/class/console/netcons_foo0/
+  total 0
+  lrwxrwxrwx 1 root root    0 May 18 13:28 subsystem -> ../../../../class/console/
+  -r--r--r-- 1 root root 4096 May 18 13:28 effective_loglevel
+  -r--r--r-- 1 root root 4096 May 18 13:28 effective_loglevel_source
+  -rw-r--r-- 1 root root 4096 May 18 13:28 loglevel
+  -rw-r--r-- 1 root root 4096 May 18 13:28 uevent
+
+See Documentation/admin-guide/per-console-loglevel.rst for more information.
+
 The remote host has several options to receive the kernel messages,
 for example:
 
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index aa840e2521c0..0828aa67c604 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -20,6 +20,8 @@ enum loglevel_source {
 	LLS_IGNORE_LOGLEVEL,
 };
 
+int console_clamp_loglevel(int level);
+
 enum loglevel_source
 console_effective_loglevel_source(int con_level);
 int console_effective_loglevel(int con_level);
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 33549b1216bc..697d89e057b2 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -197,6 +197,26 @@ static int __init control_devkmsg(char *str)
 }
 __setup("printk.devkmsg=", control_devkmsg);
 
+/**
+ * console_clamp_loglevel - Clamp a loglevel to valid console loglevel range
+ *
+ * @level: The loglevel to clamp
+ *
+ * Console loglevels must be within the range [LOGLEVEL_ALERT, LOGLEVEL_DEBUG + 1].
+ * This function clamps a given level to this valid range.
+ *
+ * Note: LOGLEVEL_EMERG (0) is outside this range, as a console at level 0
+ * would not print even KERN_EMERG messages. console_loglevel itself can still
+ * be 0, because the loglevel= boot parameter and the kernel.printk sysctl
+ * accept any value.
+ *
+ * Return: The clamped loglevel value
+ */
+int console_clamp_loglevel(int level)
+{
+	return clamp(level, LOGLEVEL_ALERT, LOGLEVEL_DEBUG + 1);
+}
+
 char devkmsg_log_str[DEVKMSG_STR_MAX_SIZE] = "ratelimit";
 #if defined(CONFIG_PRINTK) && defined(CONFIG_SYSCTL)
 int devkmsg_sysctl_set_loglvl(const struct ctl_table *table, int write,
@@ -4287,6 +4307,14 @@ void register_console(struct console *newcon)
 	u64 init_seq;
 	int err;
 
+	/*
+	 * A console which was never given a level has 0 here. Make that
+	 * LOGLEVEL_DEFAULT, so that the sysfs loglevel file never shows 0,
+	 * which it does not accept on write.
+	 */
+	if (newcon->level == 0)
+		newcon->level = LOGLEVEL_DEFAULT;
+
 	console_list_lock();
 
 	for_each_console(con) {
diff --git a/kernel/printk/sysfs.c b/kernel/printk/sysfs.c
index f593b9eee830..87e1f31f3b81 100644
--- a/kernel/printk/sysfs.c
+++ b/kernel/printk/sysfs.c
@@ -6,8 +6,176 @@
 #include <linux/slab.h>
 #include "internal.h"
 
+/**
+ * console_sysfs_read_loglevel - Locklessly read the console specific loglevel
+ *				 when accessing the related sysfs interface
+ * @con:	struct console pointer of console to read loglevel from
+ *
+ * Locklessly reading @con->level provides a consistent read value because
+ * the level is read and written as a whole int, with READ_ONCE() and
+ * WRITE_ONCE(). A reader therefore sees either the old or the new value,
+ * even if a writer races with it.
+ *
+ * Only use this function to read the loglevel via the related sysfs interface.
+ * The sysfs API makes sure that the structure cannot disappear while the
+ * interface is used.
+ *
+ * Context: Sysfs interface for the given console.
+ * Return: The current value of the @con->level field.
+ */
+static inline int console_sysfs_read_loglevel(const struct console *con)
+{
+	/*
+	 * The READ_ONCE() matches the WRITE_ONCE() when @level is modified
+	 * for registered consoles.
+	 */
+	return data_race(READ_ONCE(con->level));
+}
+
+/**
+ * console_sysfs_write_loglevel - Write the console specific loglevel via
+ *				  sysfs interface.
+ * @con:	struct console pointer of console to write loglevel to
+ * @con_level:	new loglevel value to write
+ *
+ * Only use this function to write the loglevel via the related sysfs interface.
+ * The sysfs API makes sure that the structure cannot disappear while the
+ * interface is used.
+ *
+ * The level is written without the console_list_lock, so readers of a
+ * registered console's level must use READ_ONCE() even under that lock.
+ *
+ * Context: Any context.
+ */
+static inline void console_sysfs_write_loglevel(struct console *con, int con_level)
+{
+	/*
+	 * This matches the READ_ONCE() in console_sysfs_read_loglevel() and
+	 * console_srcu_read_loglevel().
+	 */
+	WRITE_ONCE(con->level, con_level);
+}
+
+/**
+ * console_effective_loglevel_source_str - Get string name of loglevel source
+ *
+ * @con:	The console to query
+ *
+ * Returns a human-readable string describing the source of the console's
+ * effective loglevel (e.g., "local", "global", "ignore_loglevel").
+ *
+ * Return: String name of the loglevel source
+ */
+static const char *
+console_effective_loglevel_source_str(const struct console *con)
+{
+	enum loglevel_source source;
+	const char *str;
+	int con_level;
+
+	con_level = console_sysfs_read_loglevel(con);
+	source = console_effective_loglevel_source(con_level);
+
+	switch (source) {
+	case LLS_IGNORE_LOGLEVEL:
+		str = "ignore_loglevel";
+		break;
+	case LLS_LOCAL:
+		str = "local";
+		break;
+	case LLS_GLOBAL:
+		str = "global";
+		break;
+	default:
+		str = "unknown";
+		break;
+	}
+
+	return str;
+}
+
+static ssize_t effective_loglevel_source_show(struct device *dev,
+					      struct device_attribute *attr,
+					      char *buf)
+{
+	struct console *con = dev_get_drvdata(dev);
+	const char *str;
+
+	str = console_effective_loglevel_source_str(con);
+	return sysfs_emit(buf, "%s\n", str);
+}
+
+static DEVICE_ATTR_RO(effective_loglevel_source);
+
+static ssize_t effective_loglevel_show(struct device *dev,
+				       struct device_attribute *attr, char *buf)
+{
+	struct console *con = dev_get_drvdata(dev);
+	int con_level;
+
+	con_level = console_sysfs_read_loglevel(con);
+	return sysfs_emit(buf, "%d\n", console_effective_loglevel(con_level));
+}
+
+static DEVICE_ATTR_RO(effective_loglevel);
+
+static ssize_t loglevel_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct console *con = dev_get_drvdata(dev);
+	int con_level;
+
+	con_level = console_sysfs_read_loglevel(con);
+	return sysfs_emit(buf, "%d\n", con_level);
+}
+
+static ssize_t loglevel_store(struct device *dev, struct device_attribute *attr,
+			      const char *buf, size_t size)
+{
+	struct console *con = dev_get_drvdata(dev);
+	ssize_t ret;
+	int level;
+
+	ret = kstrtoint(buf, 10, &level);
+	if (ret < 0)
+		return ret;
+
+	/* -1 means "use global loglevel" */
+	if (level == -1)
+		goto out;
+
+	if (console_clamp_loglevel(level) != level)
+		return -ERANGE;
+
+	/*
+	 * If the minimum console loglevel (the third field of kernel.printk)
+	 * was raised, don't accept a per-console loglevel below it. This is
+	 * only checked here, so a level which was accepted stays as it is if
+	 * the minimum is raised afterwards.
+	 */
+	if (minimum_console_loglevel > CONSOLE_LOGLEVEL_MIN &&
+	    level < minimum_console_loglevel)
+		return -ERANGE;
+
+out:
+	console_sysfs_write_loglevel(con, level);
+	return size;
+}
+
+static DEVICE_ATTR_RW(loglevel);
+
+static struct attribute *console_sysfs_attrs[] = {
+	&dev_attr_loglevel.attr,
+	&dev_attr_effective_loglevel_source.attr,
+	&dev_attr_effective_loglevel.attr,
+	NULL,
+};
+
+ATTRIBUTE_GROUPS(console_sysfs);
+
 static const struct class console_class = {
 	.name = "console",
+	.dev_groups = console_sysfs_groups,
 };
 
 static bool console_class_registered;
-- 
2.56.1

