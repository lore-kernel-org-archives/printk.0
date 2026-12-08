Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708119;
	b=3rTG4R822YdkRudvS9Qbu2oQMnpTJWHIs/qhwKu/zvR2VUW3mq3V78XtCeIgcX3gCcx7
	 8dG0gmP7l5hpPDSFVhRe2po3vV0fMuSv7FuTNpz+lp2f5HBLYkMvaybpWA9jqGtT0l/DJ
	 kygwVhjNZ1V0ZDZKwDRgP43WASHlAEyhUzkgxR0Hc3YxLBa7qAnTpMciCKtyUF+zqChZf
	 c06oFEllvk7NTmBLaYHQpSJMQCKpmI24N9usNBv8LvCiJjthgkVHvGDGbe1HtrWTAUzCU
	 GoH6N2BSBO9Jzb8sDjHg3+pmfadoJPrXloBpnrX3m+eUiZkK0dtHekwS65NdhA2BoVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
	b=cZTB9GtWEOQ1EY4X3h5ALXqmZuDCfZ7VXvuL2tyaNlQbu9jyd65dTiE4Jj3oRN+Ppfu1
	 B57guY8xHhzWH60MiO81H23Ix4VAZMtBKwe891d4aRenahW1bErLyuJpfncpvBnQVVk9s
	 jVRBAa+qriXeEsXcRHuAgo7OCgSUCfUMUMlZ31+1gGq+zSdDgCF7zYdAiFFUuZF4lCPVY
	 KSSfFk+fFzhGsp/+LhMv5hcs9P3a1uAuGnqA1ngjMrsPbo9Zz5JmQpBLgGXkFzvt/Axvh
	 FYTwGEJeC2nLo4OZCpMfbFjlTib2ziaAwoP6oliKjqH7lpHdOfb1pYYy0FodolwSbzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OUmsp7Qc;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234EF606A32D
	for <printk@lists.linux.dev>; Tue,  8 Dec 2026 05:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234EF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OUmsp7Qc
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b6fc6923f7so32774807b3.3
        for <printk@lists.linux.dev>; Mon, 07 Dec 2026 21:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796708117; x=1797312917; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
        b=OUmsp7QcGnqKxeIkHZYd8d6H4WogrK6BckE7XnNEvJMaoOqoX0HjQRcPPrwj/tGZHc
         MH6Qmh5qDYMCINlR/ZGQdrsVhq6FDBphvOE8sluuoTogkH0MYngc1iYuNFsmkqs9shpA
         CkDmKGkAcz5NvZj1qcGNtL/EladZtek5bq/cA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708117; x=1797312917;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
        b=dobiXNwFZcWRs5cvNDFAXzRMfdJfZ8IfU6+eHJZ0F/9QRckCgWlmNeq6vZRs/dPmQe
         HFwxG4qzzjO8uIr8sifGss56IP+1xspTSpvWCPTEQkoVqGq06Kfyr0In8bsDDDgc8YC9
         1ttAaoDu7BtlWso73M+Ha4zidvLep2gBBqyu7drgy7aIKc9z1oWtzYsIe1UDFRc2YhN4
         hpTCd2fnkpfUazrZOCLE30xflE3rK/PUsvtSq50UFHEdK1fASs8dqIYHaCigB+fwk/oy
         jMF825Qr4udvXrIZ/2YlxLBRuuzZcluURUau0Bg9Ed3GSTDSX5DznLNmrksHVaJgGzP1
         JDNQ==
X-Forwarded-Encrypted: i=1; AL+hErFpuUOlp8vgMiEf8qrb9+Hvs98JqNxhG4818bvh0HF3IMY1YjYdEFZjgJv2PP1jeLCS9BcIA1M=@lists.linux.dev
X-Gm-Message-State: AB4q+uG8AQNBorP2SE9AUVQ/5f89UR+Byr+ZIJFUaeQLJ/WjHpcRKGDX
	HjsBQcpJQt2ZKVGevUFgqDI/d2RxdlfnDeVVrPvU0yNtnZx/avlxiUZb9ab8QO6yZIQ=
X-Gm-Gg: AZFdTZdsJDgfUqqx9JfE9HuVpH5nbLC0ZND+mvW5sw8Tg0DeNJQB+aGv0lPtOAJ+SRa
	JLbpew+R4g1BS3pWKK+9w4EpWgw26ATVFDK3VmjWRPRMcPnx92Ei8y13AB+4E+xQ4kFsYR3/xHU
	flGw5SCP2oQW3VOJ5HFuB8+K9Z5i6zapZLukfFJHk8pzdads1m84/kv572HgQsa6WRLUHOwcHi6
	8Xa/GkdpOLfaEWzbCLfJk+cFQcWTnlBmrlTmy63aPCQSXOP0UD7Aaix2n5e4sYOHNbHJcO53Fpc
	g+ZZkShlv6jCMhZtX0Jfw/X4Tix1R+aKSpL7yQyHShM4W1HD9ywhazV5RiWMvAM986+HNuAQ3q3
	9ACRHRZLpCVrrTHDyOdoYG/YXXcmQXqo0gC4RGgQ/AA5kMzPGF367rkFV9An+zHoUPRWZUo2Rmn
	+9bZrBfxRh/XwCYxCuM62zNudjypV7IJhVefQiDuaRAsDb7SooR7yYuXxSPpQA91TrzpvqV5+2a
	jJEaP6XmkP1xbN53knkEYwrUmasdh5yQv0nlXwBPEswKgq6ISnXr0x5Of7sCg8mdGMbYOL/6IAm
	Cwji5PcMjtep0VlyldFZTMCRAYQAb8guJUJECaa1xRmnAs/xvxVqTtoO2p6uiyv41nnLIFZStBG
	+3ybeGKP6qOz8jA+Cq/x8GCMlnCBbpy9kAb79RDHJ13Wv73QH0KJ07IPVneMyRUN8osjUbS6i/u
	0wyFvMR0fMb2rEruLL47ulq5d/ljyygCPIb/MjXm9Kxb3s2AHM0tEdIQ/RJHn3JRokafn1UFVVu
	AG5LbjZczkt6ufuZAvxHNQ=
X-Received: by 2002:a05:690c:660e:b0:8b4:cba5:fd6d with SMTP id 00721157ae682-8b660e16282mr50574577b3.66.1796708117086;
        Mon, 07 Dec 2026 21:35:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm56081187b3.25.2026.12.07.21.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:35:16 -0800 (PST)
Date: Mon, 07 Dec 2026 21:35:13 -0800
Message-ID: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] proc: consoles: Stop repeating the last console when the list
 changes between reads
To: pmladek@suse.com,
    john.ogness@linutronix.de
Cc: rostedt@goodmis.org,
    senozhatsky@chromium.org,
    printk@lists.linux.dev,
    leitao@debian.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org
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

Since commit 0d97bae9abbe ("netconsole: register one console per
target") in net-next, a console is registered or unregistered every time
a netconsole target is enabled or disabled through configfs. But this
can cause inconsistent behaviour like this;

    ttyS0                -W- (EC N  a)    4:64
    netcons_1churn10     -W- (E  N   )
    netcons_base0        -W- (E  N   )
    netcons_base0        -W- (E  N   )

The reason is that when a read() needs more of the list, seq_read_iter()
calls c_start() with the number of consoles it has shown so far.
c_start() then counts that many entries from the head of console_list to
find the next one. However, this only finds the right console if the
list hasn't changed.

In mainline with one netconsole target enabled this doesn't actually
even really need a race:

    # cd /sys/kernel/config/netconsole
    # { cat; echo 1 > t1/enabled; cat; } < /proc/consoles
    ttyS0                -W- (EC N  a)    4:64
    netcon0              -W- (E  N   )
    netcon0              -W- (E  N   )

To fix this, let's show the whole list from a single show() callback, as
/proc/filesystems does.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/proc/consoles.c | 47 +++++++++++-----------------------------------
 1 file changed, 11 insertions(+), 36 deletions(-)

diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
index b7cab1ad990d..b35867542726 100644
--- a/fs/proc/consoles.c
+++ b/fs/proc/consoles.c
@@ -12,7 +12,7 @@
 /*
  * This is handler for /proc/consoles
  */
-static int show_console_dev(struct seq_file *m, void *v)
+static void show_console_dev(struct seq_file *m, struct console *con)
 {
 	static const struct {
 		short flag;
@@ -27,7 +27,6 @@ static int show_console_dev(struct seq_file *m, void *v)
 		{ CON_ANYTIME,		'a' },
 	};
 	char flags[ARRAY_SIZE(con_flags) + 1];
-	struct console *con = v;
 	unsigned int a;
 	dev_t dev = 0;
 
@@ -65,52 +64,28 @@ static int show_console_dev(struct seq_file *m, void *v)
 		seq_printf(m, " %4d:%d", MAJOR(dev), MINOR(dev));
 
 	seq_putc(m, '\n');
-	return 0;
 }
 
-static void *c_start(struct seq_file *m, loff_t *pos)
-	__acquires(&console_mutex)
+/*
+ * A reader has to get the whole list from one walk of it. Finding the
+ * place again by position on a later read() repeats or skips consoles
+ * when the list has changed in between.
+ */
+static int consoles_show(struct seq_file *m, void *v)
 {
 	struct console *con;
-	loff_t off = 0;
 
-	/*
-	 * Hold the console_list_lock to guarantee safe traversal of the
-	 * console list. SRCU cannot be used because there is no
-	 * place to store the SRCU cookie.
-	 */
 	console_list_lock();
 	for_each_console(con)
-		if (off++ == *pos)
-			break;
-
-	return con;
-}
-
-static void *c_next(struct seq_file *m, void *v, loff_t *pos)
-{
-	struct console *con = v;
-
-	++*pos;
-	return hlist_entry_safe(con->node.next, struct console, node);
-}
-
-static void c_stop(struct seq_file *m, void *v)
-	__releases(&console_mutex)
-{
+		show_console_dev(m, con);
 	console_list_unlock();
-}
 
-static const struct seq_operations consoles_op = {
-	.start	= c_start,
-	.next	= c_next,
-	.stop	= c_stop,
-	.show	= show_console_dev
-};
+	return 0;
+}
 
 static int __init proc_consoles_init(void)
 {
-	proc_create_seq("consoles", 0, NULL, &consoles_op);
+	proc_create_single("consoles", 0, NULL, consoles_show);
 	return 0;
 }
 fs_initcall(proc_consoles_init);

base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

