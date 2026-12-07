Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617530;
	b=EAJBa35YHwTcpkF9jNgmq5z5HjkbOVuDyBWldzmp2oLpDbjqA/uQnE/0cYbTN0JwIOCB
	 qbfL4gnwWhBHDTlByzClLYQ17YoTObcAzGGk3xP/Ue9GJCXk7vtyXQnvgz8tMBzPUjnzK
	 jDVF7UNO3Ok6CaC3d0oRn7QHdtkX4DrrRfee6+QUCjkyJe1cI18te9ZBbc/bHlCGK6qgs
	 CmPs9zg01Zk0hlFGjMkMKEeTAlM3i5WEWWS8Y5Ph+n6VbVu+ZDGRLNeELP809LCQUkTZu
	 l+wKQjzNUGgaA7uzT92f/yyRrkI/9mCGjWVw8YJhERQ6yYK6M1hbRqH/vujtTV94SBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=PJgqNTsRO83srO7tewwhiY1dT1FECllkbe9HEQYGapw=;
	b=VpMMfFRL1xD7ydfHjAzLP5UE41U1/pCH7kHXZx/yslsJzDJvRh4QUtLAzIEVkRIMjQv5
	 nHDKS3hEaitZ2Y6miQieqoNPXE4fmeYxtEWz80M+a8WWPF1k/FUh5tTy6r99nmWqwYp30
	 9jPoeIQlKwhQRUVoe/PSwdfKUf8l7kEyAyiF1xcwZXd3XvLXlIAZdNGUcZdBB/5+X9a3m
	 1itR+vS1cw/S0+AZAfTcFFBu78bGATGuE4g+eS5f+NU/PaTYuNJhPSXXPqCaiBlHzuQFp
	 SlnY6d2WIT/9lSb8q14OW6v39bbzN2XrWn693iMY92zpoT9uTV4sydUG7XqKrnQ+8Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IWFilytT;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D5C606A68D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D5C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IWFilytT
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67ea52372f7so3279679d50.1
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617529; x=1797222329; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PJgqNTsRO83srO7tewwhiY1dT1FECllkbe9HEQYGapw=;
        b=IWFilytTlUnw0Ub+V7JkCxEqXyVYYlNWjIj9/0zFDcSTqw2dbJT5gN3RQhIWIJdIhk
         usQ7Sxa9Ef/gWk/xtKbehpZD6WIdIqjCaGeLoDHT+zrjOYTBNK3iMW+OZv2eakSigv3Y
         GQoeyWzBf80nHBnC9u+QYrccbFoyPXghnxzEE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617529; x=1797222329;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJgqNTsRO83srO7tewwhiY1dT1FECllkbe9HEQYGapw=;
        b=arY4A8K7Bk3ZeEXVzdyInJBhzivz2h6ya7gB4RywUUAHllf/OCVVJbgQVje0vqdo83
         2ziwBxA7P8ySgAKnrmt1x7DLOXVpuK+9cJFNPmy3Y4L4n22pfxXAQTHpVq+qgm16LsLF
         rx4NKTiVMCk/nWnZRK7iDbz4zKexlCzzmrv7KeeTxFKfOQofNCusqWx6j64gb1YZOGqa
         R0J/NJ5lPbGFQbrEWekBGPXyvfPSTnPcA8HsOxeK44uo5Wac0ZuyLjLn5NukyMGoYgqh
         jilhOqCn40x+d4M2GTpJcKFAEv7yRDQpn4fu697qGwOu2LBkDqtaVamc7bbnWD2fMTt1
         f0HQ==
X-Forwarded-Encrypted: i=1; AL+hErGicCX4r4nC+PGJq2k+fE0t6CzLwLFP61e+oGQC2H+Nb4CwMqaVgc5C/LYVdkJNUHJFW/YOvuc=@lists.linux.dev
X-Gm-Message-State: AB4q+uF5QtwgvKOFZAX7x5Q2+D3Ju2I2RFk5w6ItyyYQr6CREi4WXNMf
	GWtlGTkqrrj4bFZuFoQlP9oZ7wTzJVj/7xuc+Ue2lI95C/rCmuV9PZJgYboIUlmeAL0=
X-Gm-Gg: AZFdTZc0oZPBSJxNfPuI2kOInCF6DKZmjPRjdNTDa0cJx1NvaqkLnPpPJFJVendznmZ
	XPf8NSV1svHdEr/5rp3Cz6vcjwP13NyT2FfvEK18XQfoXs5QttxNAYTvTjZf7txzK9aivXV6pDM
	AsZC/8/syktOPn2LEe9W7nuNt7oGixBWzH7sSx9TJnG0YyNOnAwQ02R/aV2gSOkCNLtceJ489YJ
	6hJVPXU6lDZ2kvqbyiDg6zdkDOxHyNzdnTDvgyj3un4EECWk+rK4WklMCyPjmaVxjrCsUCSGbsH
	JtWybpQeHw2r+CJeD8IJtpX3rE5neEqS1w20EJM0N0DP5mpCW0lkLerRJmLQj9lBDuqJ/XRgTSe
	28RgAIPYvq9SKSIYR3Ps+YVKLEeEedJJmWWNWb2yc1xM3lT2l78FW4g9piigqWVPuSI8j+wknSi
	njiQ9M+X9OBnznU6/5/XjbBWv90hVe0WiHdK1x40ZmbZ78BhUMn43mFZEltyahLksdgfBXnb6GF
	UnLNH9BTNT9P9+DUpPXX10RxbmcanaYZAHUDyykbOz1WvelhaJgYG3OdQxdpeZYeA9LNJfFyhFD
	41NdLvHUWR2jHx7gwMFgC6wfbcedwcT/UxH3b99CkFcZEKUjRK17zNFsc1cKOdj0kLisbiJdAk2
	BnGt+WbGu+Z/Qohn4I44X3d8yrmiArWCfNsX046UWnFE0ieUE9d7Xw0EOcxaQRM0WR9zcgOXC5o
	wcVrjt8x6Mm62q5EGjaiiSYZGNoWB5jVGAx7h6suH/Rov8FmCNbB+bs0HTcJiscRszp/7te1JFw
	7T4Y4vx/Ft8cywAL+1u2s4=
X-Received: by 2002:a05:690e:b8e:b0:67d:ab84:3bc9 with SMTP id 956f58d0204a3-67f6a3a0db8mr3867586d50.5.1796617528714;
        Sun, 06 Dec 2026 20:25:28 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be01771sm4030788d50.2.2026.12.06.20.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:27 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:25 -0800
Message-ID: <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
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

The syslog() system call provides SYSLOG_ACTION_CONSOLE_OFF and
SYSLOG_ACTION_CONSOLE_ON to disable and re-enable console logging.
These actions save and restore the global console_loglevel.

With per-console loglevels, simply setting console_loglevel to
minimum_console_loglevel during CONSOLE_OFF is insufficient - consoles
with explicit per-console loglevels would continue printing based on
their local settings.

Augment these actions to also save and restore the state of
ignore_per_console_loglevel. When console logging is disabled via
syslog(), ignore_per_console_loglevel is set to true so that the
minimum_console_loglevel applies to all consoles. When logging is
re-enabled, the previous ignore_per_console_loglevel state is restored.

A forced flag tracks whether this code path actually set
ignore_per_console_loglevel, and the saved state is only restored if it
did. An override which the administrator had already set when
CONSOLE_OFF ran is thus left alone by CONSOLE_ON. Module parameter
writes don't take syslog_lock, though, so a write made between
CONSOLE_OFF and CONSOLE_ON can still be overwritten by the restore.

SYSLOG_ACTION_CONSOLE_LEVEL now emits a one-time warning the first time
it is called while ignore_per_console_loglevel is off, informing
administrators that their level change only affects consoles using the
global loglevel. The level change also properly restores
ignore_per_console_loglevel state if it was forced by a previous
CONSOLE_OFF. It tests and resets the same saved state as CONSOLE_OFF and
CONSOLE_ON, so it now does that under syslog_lock as well. Without the
lock, a concurrent CONSOLE_OFF could force the override in the middle of
that reset, which would then clear the forced flag and leave
ignore_per_console_loglevel stuck on.

These changes let dmesg --console-off and --console-on silence and
restore every console even in the presence of per-console loglevels.
dmesg --console-level still only sets the global loglevel.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 55 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 8 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 8437b8b1dbae..33549b1216bc 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1874,6 +1874,8 @@ int do_syslog(int type, char __user *buf, int len, int source)
 	struct printk_info info;
 	bool clear = false;
 	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
+	static bool saved_ignore_per_console_loglevel;
+	static bool saved_ignore_per_console_loglevel_forced;
 	int error;
 
 	error = check_syslog_permissions(type, source);
@@ -1915,9 +1917,24 @@ int do_syslog(int type, char __user *buf, int len, int source)
 	/* Disable logging to console */
 	case SYSLOG_ACTION_CONSOLE_OFF:
 		mutex_lock(&syslog_lock);
-		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
+		if (saved_console_loglevel == LOGLEVEL_DEFAULT) {
 			saved_console_loglevel = console_loglevel;
+			saved_ignore_per_console_loglevel = ignore_per_console_loglevel;
+			saved_ignore_per_console_loglevel_forced = false;
+		}
 		console_loglevel = minimum_console_loglevel;
+		if (!ignore_per_console_loglevel) {
+			/*
+			 * Remember that this path forced the override, so
+			 * that the saved value is only put back if it did.
+			 * An override which was already set is left alone by
+			 * SYSLOG_ACTION_CONSOLE_ON. Module parameter writes
+			 * don't take syslog_lock, so one made before the
+			 * restore can still be overwritten by it.
+			 */
+			ignore_per_console_loglevel = true;
+			saved_ignore_per_console_loglevel_forced = true;
+		}
 		mutex_unlock(&syslog_lock);
 		break;
 	/* Enable logging to console */
@@ -1925,20 +1942,42 @@ int do_syslog(int type, char __user *buf, int len, int source)
 		mutex_lock(&syslog_lock);
 		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
 			console_loglevel = saved_console_loglevel;
+			if (saved_ignore_per_console_loglevel_forced)
+				ignore_per_console_loglevel = saved_ignore_per_console_loglevel;
 			saved_console_loglevel = LOGLEVEL_DEFAULT;
+			saved_ignore_per_console_loglevel_forced = false;
 		}
 		mutex_unlock(&syslog_lock);
 		break;
 	/* Set level of messages printed to console */
-	case SYSLOG_ACTION_CONSOLE_LEVEL:
-		if (len < 1 || len > 8)
+	case SYSLOG_ACTION_CONSOLE_LEVEL: {
+		int new_level = len;
+
+		if (!ignore_per_console_loglevel)
+			pr_warn_once(
+				"SYSLOG_ACTION_CONSOLE_LEVEL is ignored by consoles with an explicitly set per-console loglevel, see Documentation/admin-guide/per-console-loglevel.rst\n");
+		if (new_level < 1 || new_level > 8)
 			return -EINVAL;
-		if (len < minimum_console_loglevel)
-			len = minimum_console_loglevel;
-		console_loglevel = len;
-		/* Implicitly re-enable logging to console */
-		saved_console_loglevel = LOGLEVEL_DEFAULT;
+		if (new_level < minimum_console_loglevel)
+			new_level = minimum_console_loglevel;
+
+		mutex_lock(&syslog_lock);
+		console_loglevel = new_level;
+		/*
+		 * If SYSLOG_ACTION_CONSOLE_OFF forced ignore_per_console_loglevel,
+		 * restore the previous setting so per-console loglevels continue
+		 * to work after administrators re-enable logging via syslog().
+		 */
+		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
+			if (saved_ignore_per_console_loglevel_forced)
+				ignore_per_console_loglevel = saved_ignore_per_console_loglevel;
+			/* Implicitly re-enable logging to console */
+			saved_console_loglevel = LOGLEVEL_DEFAULT;
+			saved_ignore_per_console_loglevel_forced = false;
+		}
+		mutex_unlock(&syslog_lock);
 		break;
+	}
 	/* Number of chars in the log buffer */
 	case SYSLOG_ACTION_SIZE_UNREAD:
 		mutex_lock(&syslog_lock);
-- 
2.56.1

