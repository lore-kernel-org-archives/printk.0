Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617513;
	b=iL6sn3BV7zMG0SUnIQdzyPqjhRNDxDqBcW31ugOzLR+Tb4coRw/oNC99Bl++F0XO7/1T
	 TdEHw5CV7YGLCiUk0dDFG1vx1mc+n5nPzVtNe+c1W6ZfssOSq5CWJj5/zevONHMwsp49R
	 YiYBObpg3rDxl1mohHk1qV/gWDot1FEvLtxBRtKoLO9j+Z84d8NAhYXjo2PPHgfozwVAH
	 2nJm+QKPzgbgJoA6NIyU39QKaeAFEA7xFvG8Fze+OoPUHmPcFCUhJUU+Noob+CXisjS/2
	 RSOE8E891Nm3ksrtqIXNIKW7gO3Ibcv7HwagUjBeEuHR7qjtMZb7JASzFrisW8fr0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=eK0Il79/tYTzs4LfltFSIbhrun4t+q0FlYdyLGcU4N8=;
	b=JunF2gJlRCCMPbeD5vamG0qcrj0Cu2zq7GT7TfLRE7KBQKHS13riITmjBgMrENDGNzsH
	 4BTokdGAM6KwPEZ/wOp+JnKIlvmh0NKfyKVTPGHF8QTEJLg6amDH8wkyAonvzvvbcfnbi
	 2APnlSzvQyDQXdxvrc/SvmFthDOOmRRqz86M58Wuo0/jznjvt3WEfr1D1vKpbW86ZQv+1
	 paI9Q2X1ELIGwlDnQH22e6SbdaZEqH/Ikd4pF5IvRgCrFWzi+LMUYUymyGEcOfCGU2yKm
	 1N5bO7pBDrEAH1Kp2kUH0sn8G1gkkb2JVTPHZbrilmno8kitNt3Pewt3i+M1GS6ri4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ChvrXITk;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A024606A322
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A024606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ChvrXITk
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b60548d721so21883127b3.2
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617512; x=1797222312; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eK0Il79/tYTzs4LfltFSIbhrun4t+q0FlYdyLGcU4N8=;
        b=ChvrXITkt9GXkamdYSJxPvL36hEF5tCV4gtL95iBxwNn370XFklX09Ac6HeQqiKWST
         qyiJRECVtvfo/AENN9TJvQL5VeP+1ebVN/5Gg88rK7N+8mcpROit3rU1I37tO3gaqdBO
         YqWf1sfImtydTgtNR6jfWvveFdyRRgy4sNb8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617512; x=1797222312;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eK0Il79/tYTzs4LfltFSIbhrun4t+q0FlYdyLGcU4N8=;
        b=H7KTBhqRTuNXtHPatvcFxOPIwI0zhKNz9VOqw0cPfXNNk6E9X6PUZPprz9+pv84vhh
         /2h0olihsrGYPa2LfIhv6kkn+tA0sJrrqmsz1Boj6TkMk13MCHo+2Rr6TgqqgD8FRzWE
         OLO6ioW4BXpJX9ox18f94+6FJlkCG7YlHF6Y0oXiSaxONVO/DDuTli3/6J8HBjm21IJC
         LwemDaX+uQ2aWon7xZ1Re2jYcFwCQ45BxfmSeokUMCTSHtoYUrV6hY5LlTxltej1UdK/
         vMY2HKekIAvczmDKbTEcGLFc7r+hY85ITHRTltZxTUvYyiAefYKZ7Juoy0vAL9hpkl5O
         BYOA==
X-Forwarded-Encrypted: i=1; AL+hErEDzDwpDOdDm4ShFL/Jo69i8nxbCLQd/2udfJvzJpg+rpIX6lEAQfWC+ais1TC2Sh/dNp64iuo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGKY6RvFflHBMJFNBsfC0AF1H1Y9h+j5rpp6lrQnufNuRxdnvo7
	Bk8Wf5lLONRvObpNP8CpE+i1+aNiOgYC8wtcF78+XHXiGt5MZzFzbGepR27OCLG3dzA=
X-Gm-Gg: AZFdTZd6wO9uz7EVXpqJqwXT9ymU7t6H5THZ9xteP9P6/lBQ4ywUOQ3zHcl7gCHelF9
	NoECe60HIZoxwKYAE+kQwOdPRZpNx/B4xkhTYmIqhBnQY/2tTukolI+zVN82GHHCfKo5rZzJJuZ
	KNRqKI26cFjVHxxQ9dACywTE2OcQCzosCpFpBfLqseUDDpHesxHVyeSN7DUoY9bZRGokNp8x7my
	v2H8LxwUIdTp3SwwqZnFP71Ru3lXgcVQf3TsjtmrVx3xJ4WyteKa1DgflwRpcRkDhDbiBGsnt9A
	pikDUQqKWvkzElX6dEn1049wJkzcVYRsX7hFz1Z9T3VxrPwRMRc2d89QQ1l+qo5DZzWcYRLYzB0
	HRnzQcuaH/TcIKEYX2JZsvMhhQxlbBb7U5baF3+wMQ3DgHO/FGsa+6HxdpAVkASOhBEM6GR1CUu
	w+n800L7MFl0ah1Rm/VDLzVpE6ZdsHngupsrY3ivbWOHxz9cu2xMy6d53SSbjsr99J9TgbjEDwx
	x5zlbqTXcwc4CW1RIii4Mj5syDu2Pqi5UoxsjaAj9RuKiB+tTYe1EhLf8RyXN3BQRJHONGDDDvk
	P7vfclvsuIh68HsYnWcWQZxWtLA3uMddMEsJaheZ41CAOnr0oaxFv8Y5Yhfnf7lhe8DnDN15yki
	xmiQhmAzNfOEEk32+0eZLwjfwDpHgeZ9T5dSVmJIxhHgMGUDdWQcsnOhzELIZe4FGMwK72mlbjh
	06ZSQlA3r0nULpS2bdhy8JHa7dNkjMO0QnOSjfgsaa9LVtdXiKHyA5HFKbo/FQuVsvjRCNxaP9q
	W1eSqzDQ6OUolrat9VSu9G6Fjq9U9hp2bxsvE9bEPKo
X-Received: by 2002:a05:690c:6301:b0:8b4:d9ae:5fda with SMTP id 00721157ae682-8b6606398d3mr28778637b3.12.1796617512050;
        Sun, 06 Dec 2026 20:25:12 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d59e7esm40970857b3.19.2026.12.06.20.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:10 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:07 -0800
Message-ID: <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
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

In preparation for supporting per-console loglevels, modify
printk_get_next_message() to accept the effective console loglevel
instead of the may_suppress flag. The caller decides which loglevel
applies, not printk_get_next_message().

devkmsg_read() uses CONSOLE_LOGLEVEL_MOTORMOUTH to never suppress
messages. The consoles pass their effective loglevel (currently
console_loglevel, will be per-console in later patches).

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/internal.h |  2 +-
 kernel/printk/nbcon.c    |  2 +-
 kernel/printk/printk.c   | 23 +++++++++++++----------
 3 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 183f237212e6..96524aa2ae69 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -304,7 +304,7 @@ struct printk_message {
 };
 
 bool printk_get_next_message(struct printk_message *pmsg, u64 seq,
-			     bool is_extended, bool may_supress);
+			     bool is_extended, int con_eff_level);
 
 #ifdef CONFIG_PRINTK
 void console_prepend_dropped(struct printk_message *pmsg, unsigned long dropped);
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 5f8afaca8866..a27db513a620 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1014,7 +1014,7 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 	if (!nbcon_context_enter_unsafe(ctxt))
 		return false;
 
-	ctxt->backlog = printk_get_next_message(&pmsg, ctxt->seq, is_extended, true);
+	ctxt->backlog = printk_get_next_message(&pmsg, ctxt->seq, is_extended, console_loglevel);
 	if (!ctxt->backlog)
 		return nbcon_context_exit_unsafe(ctxt);
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 06f20858ffab..55cbff58cd62 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -812,7 +812,8 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 	if (ret)
 		return ret;
 
-	if (!printk_get_next_message(&pmsg, atomic64_read(&user->seq), true, false)) {
+	if (!printk_get_next_message(&pmsg, atomic64_read(&user->seq), true,
+				     CONSOLE_LOGLEVEL_MOTORMOUTH)) {
 		if (file->f_flags & O_NONBLOCK) {
 			ret = -EAGAIN;
 			goto out;
@@ -830,7 +831,7 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 		 */
 		ret = wait_event_interruptible(log_wait,
 				printk_get_next_message(&pmsg, atomic64_read(&user->seq), true,
-							false)); /* LMM(devkmsg_read:A) */
+							CONSOLE_LOGLEVEL_MOTORMOUTH)); /* LMM(devkmsg_read:A) */
 		if (ret)
 			goto out;
 	}
@@ -1284,9 +1285,9 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(ignore_loglevel,
 		 "ignore loglevel setting (prints all kernel messages to the console)");
 
-static bool suppress_message_printing(int level)
+static bool suppress_message_printing(int level, int con_eff_level)
 {
-	return (level >= console_loglevel && !ignore_loglevel);
+	return (level >= con_eff_level && !ignore_loglevel);
 }
 
 #ifdef CONFIG_BOOT_PRINTK_DELAY
@@ -2123,7 +2124,7 @@ static inline void printk_delay(int level)
 	 * A forced message, such as the sysrq header, is always printed, so
 	 * it must be delayed.
 	 */
-	if (!is_printk_force_console() && suppress_message_printing(level))
+	if (!is_printk_force_console() && suppress_message_printing(level, console_loglevel))
 		return;
 
 	boot_delay_msec();
@@ -3038,14 +3039,15 @@ void console_prepend_replay(struct printk_message *pmsg)
  * @is_extended specifies if the message should be formatted for extended
  * console output.
  *
- * @may_supress specifies if records may be skipped based on loglevel.
+ * @con_eff_level is the effective console loglevel to use for suppression
+ * checks.
  *
  * Returns false if no record is available. Otherwise true and all fields
  * of @pmsg are valid. (See the documentation of struct printk_message
  * for information about the @pmsg fields.)
  */
 bool printk_get_next_message(struct printk_message *pmsg, u64 seq,
-			     bool is_extended, bool may_suppress)
+			     bool is_extended, int con_eff_level)
 {
 	struct printk_buffers *pbufs = pmsg->pbufs;
 	const size_t scratchbuf_sz = sizeof(pbufs->scratchbuf);
@@ -3079,9 +3081,9 @@ bool printk_get_next_message(struct printk_message *pmsg, u64 seq,
 
 	/*
 	 * Skip records that are not forced to be printed on consoles and that
-	 * has level above the console loglevel.
+	 * have a level at or above the caller's effective loglevel.
 	 */
-	if (!force_con && may_suppress && suppress_message_printing(r.info->level))
+	if (!force_con && suppress_message_printing(r.info->level, con_eff_level))
 		goto out;
 
 	if (is_extended) {
@@ -3154,7 +3156,8 @@ static bool console_emit_next_record(struct console *con, bool *handover, int co
 
 	*handover = false;
 
-	if (!printk_get_next_message(&pmsg, con->seq, is_extended, true))
+	if (!printk_get_next_message(&pmsg, con->seq, is_extended,
+				     console_loglevel))
 		return false;
 
 	con->dropped += pmsg.dropped;
-- 
2.56.1

