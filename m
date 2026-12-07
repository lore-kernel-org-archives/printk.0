Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617537;
	b=gj/3lj1jlsW4D9xz55lRkRsACYw/favRwetL8sBAXx6DhUYooKDj1RT3P3pJukPIjf7y
	 zHRWyflhipjEoE0B48/7So//ENuYbr1AKiZrcpFfmW6WU3wNhvac8pmSS5Xw7nobsDSI4
	 7tc6g+WFF3ep+xHQO4l/1MFZhlJFaI5dbwfUslOhqasv7r3ozBmc7hdX5T8hlwFF6zIRT
	 YpUApTNrpysMHCXl8kiqfN8cm+TfursFHL8p2L6ch6ux5s9Y/wz2g/Ob/8GMrvyj3bQME
	 JPQquvFw8Jrv2ogOkGR+xUJPhSXpkYRRaMOR1qxNMkcgo8ZsZNf5AnM4RRbeVOlzuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=BUc8HhppTbrQ9eCkDX4puw5ZT0mCImxftONn7jFcExw=;
	b=tIvIs9t0+p/M3lon3nA7EwP4ZZZrDyil9P73v33fjYNVJwm41tl6mFPsUwj/+hTirJfA
	 ylX0rU2hmQZSxJsg8CU+UYv3khNs5kW4IwHaG+VeH3Z1MOBy9L5lVBDcrfdYQJ2rsOWaB
	 eG+yjXfvPr2pNZcGp3PjmOU1+cfIaYBp4qchPRE0Jse+OnnA+v4Xn3fGU9rwx8gk4wToh
	 /xa4q5v2m8IoOT6jqQlZDAQVXvbDg6tXTRD94nlzVrXVa62xDx+zlcBuF0bQiUpuTfe+Z
	 Y4XiQYSIhpJTboNe14Be2kqyymWAyXEq7igLusWTCrZGyV37UBMHNfLuTYyLbU9tL2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="xgT6P/ut";
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAE8606A68E
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAE8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xgT6P/ut
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5c0d8a835so31257257b3.2
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617535; x=1797222335; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BUc8HhppTbrQ9eCkDX4puw5ZT0mCImxftONn7jFcExw=;
        b=xgT6P/ut0rjIOBAcEGwqQzUFUIPJxRzN9L2DL+HOa20PEf7u4rcaENd4ht0seq/TO8
         JADKdK0Usuzt6WfmdBImaKMYie0/LIDjOs9B8j7zXo/fUZtFpEwtCYqXETKiVv08kOFk
         AsMbegUMVVkp9I5VLUg/+joDmOwGu6c6DGOnI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617535; x=1797222335;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUc8HhppTbrQ9eCkDX4puw5ZT0mCImxftONn7jFcExw=;
        b=wLZAYyBIPjsmCXVRE3frbrEZbJUm5mdYWkFajSizG7u3h0e0dkeeJofE+P2j9hz6zV
         v7sqCcEJP5oKHfFe9v0fk4McJASfuzH4OnxRsKB26reJyrc6ZgLjhr+yVsqDVUB8XLDl
         WPGlXpRk42N8qpG8DgEJuIudlSNu6mFcMoLMGmO5j0vjQkcMPTtRxTg0fPCtjmZDRZrR
         eD+9g/s+/bDHCE9d7vjbQ8QuXZRbldS4plyJZ4sjztFPe5LC7yNw+1KGJvM6D8UZnOUM
         uYTNuw9dDaA72+Et7hE2UjPoxXNviU9lN1ofKtBBzLoFQtxgaPS7g8M0PZmxHeYaAZBm
         N6Tw==
X-Forwarded-Encrypted: i=1; AL+hErFhDJpS0Q6Y6zOu/XfiaaTtVJJR4xGkcBTVlJ3ctSzj+PoontZkfVvSgLR+Ao6NwgffYXeZ7mE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHKGyTus983YxgHXiOmsUo8NoVXMubsv0QwSrPf+Qh3wtApKjH2
	4IYvIg+WmY0sOtTeKOkXJS2p+iqVelAxeFqXSiRyBi59HpZHUEB/M4i29gs5ePs+DsE=
X-Gm-Gg: AZFdTZecjJCtrGG6IfaUYyQiOOZGvB+hY7EF0QZNud+cv0Q8Rl012IyPZ+SE3itEfFp
	Iqz+7bW1lEuquPdxJ4+xnLYkuTVgTm6Vhq5bXWeFY2jhnl/IFOdvlH84eHxBJtVp0OxhnYkKwx0
	d2FFEuLwMuBFQg5iv1zUxflpiwJ1qu3Bza6y/rwZdo/t9SYLtWQx9SA2WVa9V+xlO9jBNF9Hu5B
	Z0ZRrWUtgrFXkF+asrgHO5tXVGQesMQAGG6gqr1tLGnoCu5kxookvM2Q/6x6JB1aoiGegJk8v5T
	p3hinEvkYIlB01TueZiem07w8U2TOvfr4Bsu61k7/E9A0Rg6+PiN91nsuYpfr3ONo98KC7KuPF8
	knlnOYTRmpkvbIkg40AFfJhis8WqXLvXslE/gT5tZgUQFsphKe8Al078WfaspG3CCiSFsxAe5C7
	ZwdPV/JTSoQ1ubqhTcchvkD4IJwli1p/Jw5eIOWAqxgCAbXQgI7Tgk0vpqosOGXZ8B3QXt9Q6lS
	feuevkrGdaun/hoJC2TlhaESGTYqetS/2Bq2wnyoq3SQhzTXKnodusAtIgEOyAyH3zSQNMGBP9+
	Gz0eWR6hUM5Zn4ZMCc+XxqhKZ4uw+GVf5/Y3vmVWdNl4Z04SH7NMa2Q/ysz/pGpxyK8EykcwUuQ
	0BqfBKIQtZal4CwugQEriOelrCVhuVEoV33pTzl2BX4su3jKNTbEsMHWLnkE6ZdUG2jL/s6rp8J
	DV+jiuD1S4trHhNlIUMfNwxLoViielUzzdkNYommiXX6SVC2o3DaBRHJNqyc5u9mtPF3TX8kA+O
	AG9xc9udYGTYkbMPh7qh5k=
X-Received: by 2002:a05:690c:4cbc:b0:8b3:47fd:a020 with SMTP id 00721157ae682-8b660d93783mr48437767b3.35.1796617535402;
        Sun, 06 Dec 2026 20:25:35 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547e7sm41522007b3.17.2026.12.06.20.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:34 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:32 -0800
Message-ID: <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 14/18] printk: Support setting initial console loglevel via
 console= on cmdline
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

Extend the console= kernel command line parameter to support specifying
per-console loglevels at boot time. This is achieved by introducing a
new loglevel option that can be passed within a console= stanza.

For example, this is how one might configure a serial console to print
messages with a higher priority than loglevel 3 (KERN_ERR) at startup:

    console=ttyS0,loglevel:3

The option is only parsed for consoles given on the command line. We
strip it from the option string in place before the driver sees it,
which we can't do for the strings that other add_preferred_console()
callers pass in, because those may be read-only and it's too early to
allocate a copy.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Tested-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../admin-guide/kernel-parameters.txt         |  24 ++-
 Documentation/admin-guide/serial-console.rst  |  37 ++++-
 kernel/printk/console_cmdline.h               |   1 +
 kernel/printk/printk.c                        | 138 +++++++++++++++++-
 4 files changed, 185 insertions(+), 15 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 553bc9f476e0..65412cf715c3 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -907,13 +907,18 @@ Kernel parameters
 		ttyS<n>[,options]
 		ttyUSB0[,options]
 			Use the specified serial port.  The options are of
-			the form "bbbbpnf", where "bbbb" is the baud rate,
-			"p" is parity ("n", "o", or "e"), "n" is number of
-			bits, and "f" is flow control ("r" for RTS or
-			omit it).  Default is "9600n8".
+			the form "bbbbpnf,extra", where "bbbb" is the baud
+			rate, "p" is parity ("n", "o", or "e"), "n" is
+			number of bits, and "f" is flow control ("r" for RTS
+			or omit it). Default is "9600n8".
 
-			See Documentation/admin-guide/serial-console.rst for more
-			information.  See
+			At present the only extra option is "loglevel" to
+			set the per-console loglevel. For example:
+
+				console=ttyS0,9600n8,loglevel:3
+
+			See Documentation/admin-guide/serial-console.rst for
+			more information.  See
 			Documentation/networking/netconsole.rst for an
 			alternative.
 
@@ -3669,8 +3674,11 @@ Kernel parameters
 	loglevel=	[KNL,EARLY]
 			All Kernel Messages with a loglevel smaller than the
 			console loglevel will be printed to the console. It can
-			also be changed with klogd or other programs. The
-			loglevels are defined as follows:
+			also be changed with klogd or other programs. Note that
+			this can be overridden per-console, see
+			Documentation/admin-guide/per-console-loglevel.rst.
+
+			The loglevels are defined as follows:
 
 			0 (KERN_EMERG)		system is unusable
 			1 (KERN_ALERT)		action must be taken immediately
diff --git a/Documentation/admin-guide/serial-console.rst b/Documentation/admin-guide/serial-console.rst
index 1609e7479249..2db21e8136f3 100644
--- a/Documentation/admin-guide/serial-console.rst
+++ b/Documentation/admin-guide/serial-console.rst
@@ -32,6 +32,33 @@ The format of this option is::
 			and F is flow control ('r' for RTS). Default is
 			9600n8. The maximum baudrate is 115200.
 
+			One can also specify the per-console loglevel for this
+			console by providing a loglevel parameter, for example
+			"loglevel:4" to set this console's loglevel to 4. The
+			value provided can be from 1 (LOGLEVEL_ALERT) to 8
+			(LOGLEVEL_DEBUG + 1), and messages below that will be
+			emitted onto the console as they become available.
+
+The available loglevels are defined thus:
+
++---+--------------+-----------------------------------+
+| 0 | KERN_EMERG   | system is unusable                |
++---+--------------+-----------------------------------+
+| 1 | KERN_ALERT   | action must be taken immediately  |
++---+--------------+-----------------------------------+
+| 2 | KERN_CRIT    | critical conditions               |
++---+--------------+-----------------------------------+
+| 3 | KERN_ERR     | error conditions                  |
++---+--------------+-----------------------------------+
+| 4 | KERN_WARNING | warning conditions                |
++---+--------------+-----------------------------------+
+| 5 | KERN_NOTICE  | normal but significant condition  |
++---+--------------+-----------------------------------+
+| 6 | KERN_INFO    | informational                     |
++---+--------------+-----------------------------------+
+| 7 | KERN_DEBUG   | debug-level messages              |
++---+--------------+-----------------------------------+
+
 You can specify multiple console= options on the kernel command line.
 
 The behavior is well defined when each device type is mentioned only once.
@@ -39,11 +66,14 @@ In this case, the output will appear on all requested consoles. And
 the last device will be used when you open ``/dev/console``.
 So, for example::
 
-	console=ttyS1,9600 console=tty0
+	console=ttyS1,9600,loglevel:5 console=tty0
 
 defines that opening ``/dev/console`` will get you the current foreground
-virtual console, and kernel messages will appear on both the VGA
-console and the 2nd serial port (ttyS1 or COM2) at 9600 baud.
+virtual console, and kernel messages will appear on both the VGA console and
+the 2nd serial port (ttyS1 or COM2) at 9600 baud. The optional loglevel "5"
+indicates that this console will emit messages more serious than
+LOGLEVEL_NOTICE (that is, LOGLEVEL_WARNING and below, since more serious
+messages have lower ordering).
 
 The behavior is more complicated when the same device type is defined more
 times. In this case, there are the following two rules:
@@ -145,3 +175,4 @@ Replace the sample values as needed.
    the integration of these patches into m68k, ppc and alpha.
 
 Miquel van Smoorenburg <miquels@cistron.nl>, 11-Jun-2000
+Chris Down <chris@chrisdown.name>, 30-Nov-2026
diff --git a/kernel/printk/console_cmdline.h b/kernel/printk/console_cmdline.h
index 0ab573b6d4dc..cb3b99d31d80 100644
--- a/kernel/printk/console_cmdline.h
+++ b/kernel/printk/console_cmdline.h
@@ -7,6 +7,7 @@ struct console_cmdline
 	char	name[16];			/* Name of the driver	    */
 	int	index;				/* Minor dev. to use	    */
 	char	devname[32];			/* DEVNAME:0.0 style device name */
+	int	level;				/* Log level to use */
 	bool	user_specified;			/* Specified by command line vs. platform */
 	char	*options;			/* Options for the driver   */
 #ifdef CONFIG_A11Y_BRAILLE_CONSOLE
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 697d89e057b2..9c554ad16cca 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -2767,12 +2767,126 @@ static void set_user_specified(struct console_cmdline *c, bool user_specified)
 	console_set_on_cmdline = 1;
 }
 
+/**
+ * find_and_remove_console_option - Find and remove a named option from console options string
+ * @options: The console options string (will be modified in-place)
+ * @key: The option name to find (e.g., "loglevel")
+ * @val_buf: Buffer to store the option value (if present)
+ * @val_buf_size: Size of @val_buf
+ *
+ * This function searches for a named option in a comma-separated options string
+ * (e.g., "9600n8,loglevel:3,other:value"). If found, it extracts the value
+ * (the part after ':') and removes the entire option from the string.
+ *
+ * The function modifies @options in-place by:
+ * 1. Temporarily null-terminating option names and values during parsing
+ * 2. Restoring separators if the option isn't found
+ * 3. Removing the found option by shifting the remaining string
+ *
+ * Return: true if the option was found and removed, false otherwise
+ */
+static bool find_and_remove_console_option(char *options, const char *key,
+					   char *val_buf, size_t val_buf_size)
+{
+	bool found = false, first = true;
+	char *option, *next = options;
+
+	if (!val_buf_size)
+		return false;
+
+	while ((option = strsep(&next, ","))) {
+		char *value;
+
+		value = strchr(option, ':');
+		if (value)
+			*(value++) = '\0';
+
+		if (strcmp(option, key) == 0) {
+			found = true;
+			if (value) {
+				if (strlen(value) >= val_buf_size) {
+					pr_warn("Can't copy console option value for %s:%s: not enough space (%zu)\n",
+						option, value, val_buf_size);
+					found = false;
+				} else {
+					strscpy(val_buf, value, val_buf_size);
+				}
+			} else {
+				val_buf[0] = '\0';
+			}
+		}
+
+		if (found)
+			break;
+
+		if (next)
+			*(next - 1) = ',';
+		if (value)
+			*(value - 1) = ':';
+
+		first = false;
+	}
+
+	if (found) {
+		if (next)
+			memmove(option, next, strlen(next) + 1);
+		else if (first)
+			*option = '\0';
+		else
+			*--option = '\0';
+	}
+
+	return found;
+}
+
+/**
+ * find_and_remove_loglevel_option - Extract and remove loglevel option from string
+ *
+ * @options:	The console options string (modified in-place)
+ *
+ * Searches for a "loglevel:N" option in the options string, validates the
+ * value, and removes the option from the string if found.
+ *
+ * Return: The parsed loglevel value (> 0) on success, or a negative error code:
+ *         -ENOENT if no loglevel option was found
+ *         -EINVAL if the loglevel value could not be parsed
+ *         -ERANGE if the loglevel value is out of valid range
+ */
+static int find_and_remove_loglevel_option(char *options)
+{
+	char val[16];
+	int loglevel;
+
+	if (!find_and_remove_console_option(options, "loglevel", val,
+					    sizeof(val)))
+		return -ENOENT;
+
+	if (kstrtoint(val, 10, &loglevel)) {
+		pr_warn("Invalid console loglevel, ignoring: %s\n", val);
+		return -EINVAL;
+	}
+
+	/* Reject level 0 (KERN_EMERG) - per-console loglevel must be > 0 */
+	if (loglevel == 0) {
+		pr_warn("Per-console loglevel 0 (KERN_EMERG) is not allowed, ignoring\n");
+		return -ERANGE;
+	}
+
+	if (console_clamp_loglevel(loglevel) != loglevel) {
+		pr_warn("Per-console loglevel out of range, ignoring: %d\n", loglevel);
+		return -ERANGE;
+	}
+
+	return loglevel;
+}
+
 static int __add_preferred_console(const char *name, const short idx,
 				   const char *devname, char *options,
 				   char *brl_options, bool user_specified)
 {
+	int level = LOGLEVEL_DEFAULT;
 	struct console_cmdline *c;
-	int i;
+	int i, ret;
 
 	if (!name && !devname)
 		return -EINVAL;
@@ -2786,6 +2900,19 @@ static int __add_preferred_console(const char *name, const short idx,
 	if (name && idx < 0)
 		return -EINVAL;
 
+	/*
+	 * Only the command line can set a loglevel, because options from
+	 * other callers may not be ours to modify in place.
+	 */
+	if (user_specified && options) {
+		ret = find_and_remove_loglevel_option(options);
+		if (ret > 0)
+			level = ret;
+
+		if (!*options)
+			options = NULL;
+	}
+
 	/*
 	 *	See if this tty is not yet registered, and
 	 *	if we have a slot free.
@@ -2810,6 +2937,9 @@ static int __add_preferred_console(const char *name, const short idx,
 			if (options)
 				c->options = options;
 
+			if (level != LOGLEVEL_DEFAULT)
+				c->level = level;
+
 			set_user_specified(c, user_specified);
 			return 0;
 		}
@@ -2822,7 +2952,9 @@ static int __add_preferred_console(const char *name, const short idx,
 		strscpy(c->name, name);
 	if (devname)
 		strscpy(c->devname, devname);
+
 	c->options = options;
+	c->level = level;
 	set_user_specified(c, user_specified);
 	braille_set_options(c, brl_options);
 
@@ -4165,9 +4297,6 @@ static int try_enable_preferred_console(struct console *newcon,
 			if (newcon->index < 0)
 				newcon->index = c->index;
 
-			/* TODO: will be configurable in a later patch */
-			newcon->level = LOGLEVEL_DEFAULT;
-
 			if (_braille_register_console(newcon, c))
 				return 0;
 
@@ -4175,6 +4304,7 @@ static int try_enable_preferred_console(struct console *newcon,
 			if (err)
 				return err;
 		}
+		newcon->level = c->level;
 		newcon->flags |= CON_ENABLED;
 		if (i == preferred_console)
 			newcon->flags |= CON_CONSDEV;
-- 
2.56.1

