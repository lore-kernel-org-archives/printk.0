Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907918;
	b=gEenSZpkmLPTl+T5dDNpO3Sidlp8kgRYDi2VRN/GBxoVx85PJiVr0MNM/12rH/5+7TxX
	 t9cidJvoacRiliBwoy7kG7jDpYWK4rX2drqxntOxjR2vYdjk73lepKQAmMqwXa7SMimQg
	 CP2lTAGAYl1dDmRtKLZxMZQ/G63UkZcFJ5ZO6OFMFnfmQenezUfPxfrDAWQKmYl/GWwje
	 GYD07aHE0b53icyhGpLsTR7KZmwdKmxrSesXDwcDZl8UCdAAvSVLXGhvhrwutJLC0CSk3
	 gPOyA11gBiRuo5nRAdpp8fziDr0MzrAe8hjo0eablzQX9NNzAB6VP5PDy+JahJsxCzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907918;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xFfTIhKDJhi6f8IgrjtXr9LURr4D3ep8W5D/6J4ig2g=;
	b=slIOax/HDIOxHKXLsskuGFc29kLH3qRrSHuFn6GN//r1HY2F0ZvPMcCb2YTaKI5/psYp
	 pfmoplB6xHwiBwfWLv9VTOs1YR6ANAPDnyaIkf7vr0C0cR2+CGOGsw+na5pW2b3wMawDO
	 I+TC/HnLSBQ6qu2RJuSvs/coIHvO41dh6wdDSaZydI3dHrA7GlpinfO9eyyLiuyRWU4e9
	 D++xcRBKYesoXcUhm5qc/6uleg14xmuP1UNxackCyVNMz1KPPquQ3++GrfuGro8o7Pj+P
	 aPWFfjHnP6sShTnYnH25LZMamM1htaBVFQkHmerutrNdcrQqJW9jtnpScIRZou3/QNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J5GYpNz1;
	arc=none smtp.remote-ip=95.215.58.240
Received: from mta1.migadu.com (out-240.mta1.migadu.com [95.215.58.240])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB25606A337
	for <printk@lists.linux.dev>; Tue, 22 Dec 2026 02:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB25606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J5GYpNz1
X-Envelope-To: printk@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=6rRzi0SwGbwaaokUTZAt1CBh1EHs9l+VaRmT0jxdEfg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797907915; v=1; x=1798512715;
 b=J5GYpNz1HQ9wt2vRZ6ZdFieZRiQSXJd4/eMfOn2HvRrO/g1os6TtD7O2DqGeNuJOYUu3rekx
 mAEErjaP+08QNeRdrFAlRhS0pVwXVOGwrc00UZHpOgTYzSpSWrvBskFhyqJF83xH98hUYS4bibx
 bhz+QUaeviTqYa6MqG9AGzXA=
X-Envelope-To: printk@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3e0e0544dfa8c78d;
	Tue, 22 Dec 2026 02:51:55 +0000
X-Mizu-Trace-ID: 3e0e0544dfa8c78d
X-Migadu-Flow: FLOW_OUT
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
To: printk@lists.linux.dev,
	Petr Mladek <pmladek@suse.com>
Cc: John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Joel Granados <joel.granados@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: [PATCH v2 2/2] printk: use READ_ONCE()/WRITE_ONCE() for console loglevel
Date: Tue, 22 Dec 2026 11:51:17 +0900
Message-ID: <20261222025117.1129131-3-xuanqiang.luo@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222025117.1129131-1-xuanqiang.luo@linux.dev>
References: <20261222025117.1129131-1-xuanqiang.luo@linux.dev>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

console_loglevel, minimum_console_loglevel, and force_minimum_loglevel
are read without locking in suppress_message_printing() and other printk
paths, while being updated concurrently via syslog(2),
/proc/sys/kernel/printk (which already uses WRITE_ONCE() in
proc_dointvec()), SysRq, and console_verbose().

Annotate these lockless reads and writes in kernel/printk/printk.c --
along with the console_printk[] read snapshot in
printk_sysctl_set_loglvl() -- with READ_ONCE()/WRITE_ONCE() to prevent
load/store tearing and compiler reloading.

Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
 kernel/printk/printk.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 23e3ab1cd98f..d69b0db05094 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1288,7 +1288,7 @@ static bool __read_mostly force_minimum_loglevel;
 
 static void clear_force_minimum_loglevel(void)
 {
-	force_minimum_loglevel = false;
+	WRITE_ONCE(force_minimum_loglevel, false);
 }
 
 static bool suppress_message_printing(int level)
@@ -1299,10 +1299,10 @@ static bool suppress_message_printing(int level)
 	if (unlikely(ignore_loglevel))
 		return false;
 
-	if (unlikely(force_minimum_loglevel))
-		check_console_loglevel = minimum_console_loglevel;
+	if (unlikely(READ_ONCE(force_minimum_loglevel)))
+		check_console_loglevel = READ_ONCE(minimum_console_loglevel);
 	else
-		check_console_loglevel = console_loglevel;
+		check_console_loglevel = READ_ONCE(console_loglevel);
 
 	return level >= check_console_loglevel;
 }
@@ -1799,21 +1799,25 @@ int do_syslog(int type, char __user *buf, int len, int source)
 		break;
 	/* Disable logging to console */
 	case SYSLOG_ACTION_CONSOLE_OFF:
-		force_minimum_loglevel = true;
+		WRITE_ONCE(force_minimum_loglevel, true);
 		break;
 	/* Enable logging to console */
 	case SYSLOG_ACTION_CONSOLE_ON:
 		clear_force_minimum_loglevel();
 		break;
 	/* Set level of messages printed to console */
-	case SYSLOG_ACTION_CONSOLE_LEVEL:
+	case SYSLOG_ACTION_CONSOLE_LEVEL: {
+		int min_loglevel;
+
 		if (len < 1 || len > 8)
 			return -EINVAL;
-		if (len < minimum_console_loglevel)
-			len = minimum_console_loglevel;
+		min_loglevel = READ_ONCE(minimum_console_loglevel);
+		if (len < min_loglevel)
+			len = min_loglevel;
 		/* Implicitly re-enable logging to console */
 		set_console_loglevel_force(len);
 		break;
+	}
 	/* Number of chars in the log buffer */
 	case SYSLOG_ACTION_SIZE_UNREAD:
 		mutex_lock(&syslog_lock);
@@ -1873,12 +1877,13 @@ int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
 	int err;
 
 	if (!write) {
-		if (force_minimum_loglevel) {
+		if (READ_ONCE(force_minimum_loglevel)) {
+			int min_loglevel = READ_ONCE(minimum_console_loglevel);
 			int val[ARRAY_SIZE(console_printk)] = {
-				minimum_console_loglevel,
-				default_message_loglevel,
-				minimum_console_loglevel,
-				default_console_loglevel,
+				min_loglevel,
+				READ_ONCE(default_message_loglevel),
+				min_loglevel,
+				READ_ONCE(default_console_loglevel),
 			};
 			const struct ctl_table tmp = {
 				.data = val,
@@ -2828,13 +2833,13 @@ static bool printk_console_no_auto_verbose;
  */
 void set_console_loglevel_force(int level)
 {
-	console_loglevel = level;
+	WRITE_ONCE(console_loglevel, level);
 	clear_force_minimum_loglevel();
 }
 
 void console_verbose(void)
 {
-	if (console_loglevel && !printk_console_no_auto_verbose)
+	if (READ_ONCE(console_loglevel) && !printk_console_no_auto_verbose)
 		set_console_loglevel_force(CONSOLE_LOGLEVEL_MOTORMOUTH);
 }
 EXPORT_SYMBOL_GPL(console_verbose);
-- 
2.43.0

