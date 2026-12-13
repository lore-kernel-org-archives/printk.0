Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135460;
	b=W5t5JgzmQxIfYFeiuGc/sp8dM/YtshIG14t4+Yw4YooW7hA/18x0bDTb/YgITUO+mNQE
	 485koXNFj8rEzbdGSVKcLa0iWkW+oO18z3Wizq/PXOLuNhCJuGw2QJCrKt4iSYGfIKj46
	 fnnggVxAkNOyVF7t+rWDeWagscdp6l4B9zhvnHMS5gJX+s1d38mvd3Fn7PZH8O/noM2Uh
	 PSJfnQUI829XJoiTaW1j+s7XSjCZH9kv+vSLSREVA+ER24oJRpXB9sAB/VDosJ0tw0ouX
	 U2lmRJUfZuiXBZi+MFp4lhH4d9D1S6l6uBvQEa0jv+IZtCoobgIBPWXrI3f4mwpLsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135460;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OAyJdGFP1CAtCefTNyynvMSXNst2xMGUcn3DSw9q/7I=;
	b=2ACqUmSPG0Q+phcAepKVIVXubpRx7We+Wami3kPhSam0zNZPCEHsv1b+tp6B3/WILXwn
	 CqC4ccUu8ZC3qGBtYj6B3CNdUKFdifMd5GRX/RFBvJ9EjgsE3hhWbyYtYks4SbGplYZ47
	 5MEj5cNXpugQD47/QatHC0aSF7qV3YOZMpcD9viopjPiWjhOWCK/ngSVpYf+0Q0DeHAEe
	 ZtK0iw5kBaFJdl4Zay2yc9YA9NKie4BlIgWpIatUOW0l+7BeIeeOB2t5PhxQ0BoFTX1Dq
	 HQBt18ZeFBLZ/uFeHcwOjYPerpymIWFBYVEfPesCa4YJzEcNPLFR+aHqmg0q2FXXiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V8VDihwI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KgOs0wi+;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326A0606A6A9
	for <printk@lists.linux.dev>; Sun, 13 Dec 2026 04:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 326A0606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V8VDihwI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KgOs0wi+
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797135450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OAyJdGFP1CAtCefTNyynvMSXNst2xMGUcn3DSw9q/7I=;
	b=V8VDihwIxJRr0P1QHStm7rXiXy/cqV1mmqZSUKFiMLNprPHSdQL1YFsjT+NtgULkXUAnn/
	sx9YSHW37y7xI/gBJV2Tw/RMstCVvmeZwiq2MJQRmDGhrgr67+WXX5S1+P7G0+JvatRSuS
	7BRPIFWPRPvBEvkMc6Y7IhqUWWwOudyO2EipVRv03hbeZKHq8AHrJQkf2ftTGyasn9WMyW
	qiddpQzQ+qKcZf1fhzirfvz+3MFnoQV4yA1vNqh3qAXsO+ns26T/rUcIRSPjXJ/QJoqCVa
	CIJ3wkIMIcMc/DW1ae7XTcQ6EMtkiu9NjZLyOVtSj/rrm5+Mcc/yikjXaPF9Vw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797135450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OAyJdGFP1CAtCefTNyynvMSXNst2xMGUcn3DSw9q/7I=;
	b=KgOs0wi+E+xakmH3cR88Ym/AcxZJvc5jOaIhMCUywKTGsMKwpW8mCmYnHXGnuEAK4xEwrj
	SntioMZ7YDxU64Aw==
To: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Breno Leitao <leitao@debian.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH printk v5 5/8] printk: nbcon: Expand unsafe takeover check for general unsafe
Date: Sun, 13 Dec 2026 05:19:27 +0106
Message-ID: <20261213041727.551897-6-john.ogness@linutronix.de>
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

Currently nbcon_allow_unsafe_takeover() is identifying if hostile
takeovers are permitted.

In order to support unsafe flush policies for CON_NBCON_ATOMIC_UNSAFE,
there needs to be a distinction between atomic flushing using an
unsafe implementation or atomic flushing via hostile takeover. The
former could be allowed in non-panic, whereas the latter is only
allowed on the panic CPU.

Rename nbcon_allow_unsafe_takeover() to nbcon_check_unsafe() and
change its purpose to identify if unsafe console usage (in general)
is allowed. If yes, additionally hostile takeover can be allowed when
on the panic CPU.

This opens the door for unsafe flushing (with safe ownership) for
non-panic situations.

Also expand the comments for the WARN verifying no hostile takeover
attempts during non-panic. The detailed description will hopefully
remind us of the _necessity_ of restricting hostile takeovers to
the panic CPU.

No functional change.

Signed-off-by: John Ogness <john.ogness@linutronix.de>
---
 kernel/printk/nbcon.c | 35 +++++++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 29636a3400a86..396fe87b309ef 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -557,7 +557,13 @@ static int nbcon_context_try_acquire_hostile(struct nbcon_context *ctxt,
 	if (!ctxt->allow_unsafe_takeover)
 		return -EPERM;
 
-	/* Ensure caller is allowed to perform unsafe hostile takeovers. */
+	/*
+	 * Ensure caller is allowed to perform unsafe hostile takeovers.
+	 * It is deeply hard-coded that hostile takeovers must only occur
+	 * on the panic CPU. For example, the single dedicated buffer
+	 * @panic_nbcon_pbufs and the wide use of panic_on_other_cpu() to
+	 * satisfy ownership and waiter rules.
+	 */
 	if (WARN_ON_ONCE(ctxt->prio != NBCON_PRIO_PANIC))
 		return -EPERM;
 
@@ -1454,28 +1460,36 @@ enum nbcon_prio nbcon_get_default_prio(void)
 }
 
 /**
- * nbcon_allow_unsafe_takeover - Check if unsafe console takeovers are allowed
- *					for a specified reason
+ * nbcon_check_unsafe - Check if unsafe console usage is allowed for a
+ *			specified reason
  *
- * @reason:	The reason for the unsafe takeover
+ * @reason:			The reason for the unsafe usage
+ * @allow_unsafe_takeover:	True, when unsafe hostile takeovers are
+ *				allowed (output)
  *
- * Return:	True, when it is permitted to perform unsafe console printing
+ * Return:	True, when allowed to perform unsafe console usage
+ *
+ * In addition, @allow_unsafe_takeover is set to true when it is allowed
+ * to perform unsafe hostile takeovers. Otherwise it is set to false.
  */
-static bool nbcon_allow_unsafe_takeover(enum pr_flush_reason reason)
+static bool nbcon_check_unsafe(enum pr_flush_reason reason, bool *allow_unsafe_takeover)
 {
 	enum nbcon_prio prio = nbcon_get_default_prio();
 	bool ret = false;
 
+	*allow_unsafe_takeover = false;
+
 	switch (reason) {
 	case PR_FLUSH_REASON_RUNTIME:
 		/* Never unsafe flush during runtime. */
 		break;
 	case PR_FLUSH_REASON_HANG:
 		/*
-		 * Always unsafe flush
+		 * Always unsafe flush and allow hostile takeover
 		 * on panic hang.
 		 */
 		if (prio == NBCON_PRIO_PANIC) {
+			*allow_unsafe_takeover = true;
 			ret = true;
 		}
 		break;
@@ -1674,6 +1688,7 @@ static void __nbcon_atomic_flush_pending(enum pr_flush_reason reason, u64 stop_s
 {
 	bool allow_unsafe_takeover;
 	struct console *con;
+	bool allow_unsafe;
 	int cookie;
 
 	cookie = console_srcu_read_lock();
@@ -1683,13 +1698,13 @@ static void __nbcon_atomic_flush_pending(enum pr_flush_reason reason, u64 stop_s
 		if (!(flags & CON_NBCON))
 			continue;
 
-		allow_unsafe_takeover = nbcon_allow_unsafe_takeover(reason);
+		allow_unsafe = nbcon_check_unsafe(reason, &allow_unsafe_takeover);
 
 		/*
 		 * Include consoles with unsafe write_atomic() implementations
-		 * when unsafe hostile takeovers are allowed.
+		 * when console unsafe usage is allowed.
 		 */
-		if (!console_is_usable_unsafe(con, flags, true, allow_unsafe_takeover))
+		if (!console_is_usable_unsafe(con, flags, true, allow_unsafe))
 			continue;
 
 		if (nbcon_seq_read(con) >= stop_seq)
-- 
2.47.3

