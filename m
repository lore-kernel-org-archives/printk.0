Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135458;
	b=saMCT3pE//foCZNktoh7MKNYhuRlpS3Kylgt3/Wde/MzvrV4nyx1Nd0/ccPddLVqGQio
	 OGrQh9VKxpz+F1p3D3DIPny3kKxECtFvkwyWXKY4H3MwHPonfqS5/KlZ9/KZxrVMiCQfg
	 PoXHLaZPRfRN9b4+AE+IMvT/9VzpdK+oDSUInyUoWCTIr8mm+t/2bAzG3ZcmkplFIGE1B
	 1gRDgm9ZpThkmQegAG8ID+kBIwgEFxXYHtL44w/eo3HlI/gv0Yi7WKrskxqwkzNT2XJ5A
	 BCpDf5Eg43jC9xNHVzjKnmwH+CZ5f7uLITWdanTpyN3kzkJMk1vAF8GwtlvsWnnC0PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135458;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m294e7wPWJVgmwd6XD8geAdCLk7q4gout/1dc9E8SQA=;
	b=O+X3/+hnUtYABqW4TbXVL3/9CbI6kO8e9s01Kbf+XIpmgC8kXnAKjJwuNAkyq36czlRJ
	 lM/3BS4t8LU/RFNXioi/lMb2JJzt0wQokgqEqvfuIWWphxYY7h9x6CBndUKa0YfcH6Htw
	 fe84q/aXB886bE2FLxdTIRPpTpjFQ8HmG8EJ8cna5OeeqBheK28WD9U6sJQewv/kcR5W8
	 5WR4kV+oyAtBV7U1nUc9liFc49mZmVxPVaHO1VQLb6y3ByFwbFYnpVXBIkC9xafRd56aw
	 QaCuNOHeMa+XyIlylZSyfp/VMPUVH2smeMsqLaJE0UO1FXFvELKJIBI9t2VJsDiHfzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Jv0//uEa";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/VzcfYc6";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D52606A329
	for <printk@lists.linux.dev>; Sun, 13 Dec 2026 04:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D52606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Jv0//uEa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/VzcfYc6
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797135449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m294e7wPWJVgmwd6XD8geAdCLk7q4gout/1dc9E8SQA=;
	b=Jv0//uEaH6eGeW4KNyP7wcVwgnDtSJqm7IOi6CK76DkHf+ODC6nLS+R9qjOoorXJBYlyWC
	l/2YrTlB95iz+QWwgGAoZM7cusUoLQ3rrou0nIbSH0DNxpoYgnB4dW7AaDYZVp2FGWjFf7
	nidAaOEvZiHOjzqbWwxWiwR6bNNoSU0k66Ss2ueVLYEsqB0p7DcxBSPMKHNd/Uec2yp/Bp
	eZzqwGwd0gV2Rch4cGhajZkauqpMZAvNWfVMVB+76aLH8SpbkeIMv+9XzZzNG3kagxAX7f
	ax+iwLaQrJHsoCHAuSJV2fcwlxLmY4KIP/e4h4p1X3RWMHSKoCmn3yZYegb/yQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797135449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m294e7wPWJVgmwd6XD8geAdCLk7q4gout/1dc9E8SQA=;
	b=/VzcfYc6zulBUpevyCcirKVorRfLkc5CBuFJgNJnyxJaDX7e7XzqVIsr2M6oSmXOWfVw7i
	hsU6kbmID8ArR3Cw==
To: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Breno Leitao <leitao@debian.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Rio <rioo.tsukatsukii@gmail.com>,
	Bradley Morgan <brads@mainlining.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Gal Pressman <gal@nvidia.com>,
	Alessandro Carminati <acarmina@redhat.com>,
	Pnina Feder <pnina.feder@mobileye.com>
Subject: [PATCH printk v5 1/8] printk: Introduce and specify flush reasons
Date: Sun, 13 Dec 2026 05:19:23 +0106
Message-ID: <20261213041727.551897-2-john.ogness@linutronix.de>
In-Reply-To: <20261213041727.551897-1-john.ogness@linutronix.de>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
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

Prepare for per-console unsafe atomic flushing policies by
introducing enum pr_flush_reason to classify various reasons
for performing a printk backlog flush. Specify the reason for
nbcon_atomic_flush_unsafe().

Propagate the reason down to __nbcon_atomic_flush_pending(),
where consoles are selected for atomic flushing.

Update the nbcon_atomic_flush_unsafe() and
__nbcon_atomic_flush_pending() call sites to specify the flush
reason.

Note that PR_FLUSH_REASON_RUNTIME is used for cases where the
reason for the flush is not clearly defined.

No functional change.

Signed-off-by: John Ogness <john.ogness@linutronix.de>
---
 include/linux/printk.h | 18 ++++++++++++++++--
 kernel/panic.c         |  2 +-
 kernel/printk/nbcon.c  | 11 +++++++----
 3 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/include/linux/printk.h b/include/linux/printk.h
index 09a28181ef851..3d24ecf6b2cab 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -145,6 +145,20 @@ void early_printk(const char *s, ...) { }
 
 struct dev_printk_info;
 
+/**
+ * enum pr_flush_reason - Reason for a flush
+ * @PR_FLUSH_REASON_RUNTIME:	A flush while the kernel is running
+ * @PR_FLUSH_REASON_HANG:	The kernel is ending and will enter an
+ *				infinite loop
+ *
+ * Flush reasons are used to determine if unsafe atomic flushing should be
+ * performed, based on individual console policies.
+ */
+enum pr_flush_reason {
+	PR_FLUSH_REASON_RUNTIME,
+	PR_FLUSH_REASON_HANG,
+};
+
 #ifdef CONFIG_PRINTK
 asmlinkage __printf(4, 0)
 int vprintk_emit(int facility, int level,
@@ -207,7 +221,7 @@ void console_try_replay_all(void);
 void printk_legacy_allow_panic_sync(void);
 extern bool nbcon_device_try_acquire(struct console *con);
 extern void nbcon_device_release(struct console *con);
-void nbcon_atomic_flush_unsafe(void);
+void nbcon_atomic_flush_unsafe(enum pr_flush_reason reason);
 bool pr_flush(int timeout_ms, bool reset_on_progress);
 #else
 static inline __printf(1, 0)
@@ -318,7 +332,7 @@ static inline void nbcon_device_release(struct console *con)
 {
 }
 
-static inline void nbcon_atomic_flush_unsafe(void)
+static inline void nbcon_atomic_flush_unsafe(enum pr_flush_reason reason)
 {
 }
 
diff --git a/kernel/panic.c b/kernel/panic.c
index a4dbb6b8cd2bf..8dbee0afd4262 100644
--- a/kernel/panic.c
+++ b/kernel/panic.c
@@ -765,7 +765,7 @@ void vpanic(const char *fmt, va_list args)
 	 * Explicitly flush the kernel log buffer one last time.
 	 */
 	console_flush_on_panic(CONSOLE_FLUSH_PENDING);
-	nbcon_atomic_flush_unsafe();
+	nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_HANG);
 
 	local_irq_enable();
 	for (i = 0; ; i += PANIC_TIMER_STEP) {
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 5f8afaca88665..eab03199dfa76 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1652,9 +1652,10 @@ static void nbcon_atomic_flush_pending_con(struct console *con, u64 stop_seq)
 /**
  * __nbcon_atomic_flush_pending - Flush all nbcon consoles using their
  *					write_atomic() callback
+ * @reason:			The reason for the flush
  * @stop_seq:			Flush up until this record
  */
-static void __nbcon_atomic_flush_pending(u64 stop_seq)
+static void __nbcon_atomic_flush_pending(enum pr_flush_reason reason, u64 stop_seq)
 {
 	struct console *con;
 	int cookie;
@@ -1688,20 +1689,22 @@ static void __nbcon_atomic_flush_pending(u64 stop_seq)
  */
 void nbcon_atomic_flush_pending(void)
 {
-	__nbcon_atomic_flush_pending(prb_next_reserve_seq(prb));
+	__nbcon_atomic_flush_pending(PR_FLUSH_REASON_RUNTIME, prb_next_reserve_seq(prb));
 }
 
 /**
  * nbcon_atomic_flush_unsafe - Flush all nbcon consoles using their
  *	write_atomic() callback and allowing unsafe hostile takeovers
  *
+ * @reason:	The reason for the flush
+ *
  * Flush the backlog up through the currently newest record. Unsafe hostile
  * takeovers will be performed, if necessary.
  */
-void nbcon_atomic_flush_unsafe(void)
+void nbcon_atomic_flush_unsafe(enum pr_flush_reason reason)
 {
 	panic_nbcon_allow_unsafe_takeover = true;
-	__nbcon_atomic_flush_pending(prb_next_reserve_seq(prb));
+	__nbcon_atomic_flush_pending(reason, prb_next_reserve_seq(prb));
 	panic_nbcon_allow_unsafe_takeover = false;
 }
 
-- 
2.47.3

