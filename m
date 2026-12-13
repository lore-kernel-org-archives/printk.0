Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135458;
	b=Gewlnth6NDa2+AmqJMaJG2eFFEZX5o3c7aKkjGNTlA/kzeB8ILob6OjdgnRy1EacoiAx
	 MbLR+4lUXmc8raZEpmzSN7Bb/4AEOkAcvQmGABW+V7rUm2jvoJKSUibNG9b0DviH3ifd9
	 zQi/ZrVTdPBULWi8o868fkvaXOyGocgH5+LuMGynMBGdGDITzb6Zb6lr0NrrFiKoXKuCV
	 38GOHnYH01lMZT9MiVg670jAQQcuypKjSLtgW8hM+ErL1QPHNR1R5JW70mtAPxNOpc05B
	 QFx+GaXOGDMNka0cCerV4gfKjJJzNCT/XAg3mAMWC42gJSAILxM+695m3MOCyo/83DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135458;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RncrdmEokR25PgPKERNbhKKUrVd61lR0wkM5toXVyks=;
	b=Slho4ptN2pHZ4dRw6j6dAfzoWC5u7ubXQ2Ji0Gdt7D/2k7/Db2gXQEKw2TtOQPe7SUoc
	 u4XRtM3IFrPwKXQRGyhUGAMP4iOFXE0w84fKjvYMHuuKTGmWXMz8Sej3dZXHSlqTr8Viy
	 vHgDHNXCmUP9CCUALh2CLvQvGkHHJJrXLPFnL8e7prJNsKEPVd2PYTHgOINzklWPtkvSj
	 MFjSH//DYz3ft7jVr4Paso+Xoz8L93CedafKzAYTBqrVpD61T4slBcIlSWpsdwqBD8Baj
	 6cB3ssIIMrLwU79aNihRgs3Ohc4U77e5axT5SFjS9qVw+gYof1rA4odErzHIpmEWr7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EcAZwYy0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DRGd3qtb;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBCB606A33E
	for <printk@lists.linux.dev>; Sun, 13 Dec 2026 04:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBCB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EcAZwYy0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DRGd3qtb
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797135450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RncrdmEokR25PgPKERNbhKKUrVd61lR0wkM5toXVyks=;
	b=EcAZwYy0eUFAvXashA4ynHHjpNHovQNJ5F+P4IfXN/mkfkL05EL73/NAyoVtI4nn68DyPh
	AeG8XmmN9qsVLidQX0XS50okAsBsHD1M/8Hc5j5iZFikWPqZ6lhUnsAxuI9hiPTMxJNq5I
	pEDU3G6ZaDoi84weI6VskK3dh0KKC0U4jVTLOCTjchHqGl+Su4k7FcKjD9uujVUaCCkgOD
	EcYltIEl3fPQ6OWqRzfA+8D2Ku2O1BG6/r5wAH0Z2BGHQvfaUugASNm1Rj7KTpOsmCRVU9
	8zSAakoB43UjP0NZ3w2u+s27ZnsdX2ju0TIkhNwdBf1qRBp5+3RuMY04JUHyMA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797135450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RncrdmEokR25PgPKERNbhKKUrVd61lR0wkM5toXVyks=;
	b=DRGd3qtbMmesWiwGPIu14ac7ODLP1ZzmkATdNKMp8+CnW2VPQhgvFTyGju3LV5AjzN6NBl
	6ZIWnpR86SKilBDA==
To: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Breno Leitao <leitao@debian.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH printk v5 4/8] printk: nbcon: Use @reason instead of global variable to check flush policy
Date: Sun, 13 Dec 2026 05:19:26 +0106
Message-ID: <20261213041727.551897-5-john.ogness@linutronix.de>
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

Currently nbcon_allow_unsafe_takeover() is a hack, relying on the
temporary setting of a global variable @panic_nbcon_allow_unsafe_takeover
as a gate to determine if unsafe flushing is allowed. This hack works
because unsafe flushing is only performed at the end of panic().
However, this hack is _not_ sufficient if unsafe flushing is to be
allowed in other contexts.

Since at the end of panic() nbcon_atomic_flush_unsafe() is called with
PR_FLUSH_REASON_HANG, it is possible to identify when unsafe atomic
flushing is allowed using:

	PR_FLUSH_REASON_HANG && panic_on_this_cpu()

rather than:

	panic_nbcon_allow_unsafe_takeover && panic_on_this_cpu()

This allows removing the global variable hack and opens the door for
unsafe flushing to be allowed in other contexts.

Provide nbcon_allow_unsafe_takeover() the flush @reason to implement
the check.

No functional change.

Signed-off-by: John Ogness <john.ogness@linutronix.de>
---
 The PR_FLUSH_REASON_HANG case causes a checkpatch warning and
 also unnecessarily uses multi-line comments. But this helps to
 avoid churn with the next patch.

 kernel/printk/nbcon.c | 39 ++++++++++++++++++++++++---------------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index b3c33955518f4..29636a3400a86 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1453,24 +1453,35 @@ enum nbcon_prio nbcon_get_default_prio(void)
 	return NBCON_PRIO_NORMAL;
 }
 
-/*
- * Track if it is allowed to perform unsafe hostile takeovers of console
- * ownership. When true, console drivers might perform unsafe actions while
- * printing. It is externally available via nbcon_allow_unsafe_takeover().
- */
-static bool panic_nbcon_allow_unsafe_takeover;
-
 /**
  * nbcon_allow_unsafe_takeover - Check if unsafe console takeovers are allowed
+ *					for a specified reason
  *
- * Return:	True, when it is permitted to perform unsafe console printing
+ * @reason:	The reason for the unsafe takeover
  *
- * This is also used by console_is_usable() to determine if it is allowed to
- * call write_atomic() callbacks flagged as unsafe (CON_NBCON_ATOMIC_UNSAFE).
+ * Return:	True, when it is permitted to perform unsafe console printing
  */
-static bool nbcon_allow_unsafe_takeover(void)
+static bool nbcon_allow_unsafe_takeover(enum pr_flush_reason reason)
 {
-	return panic_on_this_cpu() && panic_nbcon_allow_unsafe_takeover;
+	enum nbcon_prio prio = nbcon_get_default_prio();
+	bool ret = false;
+
+	switch (reason) {
+	case PR_FLUSH_REASON_RUNTIME:
+		/* Never unsafe flush during runtime. */
+		break;
+	case PR_FLUSH_REASON_HANG:
+		/*
+		 * Always unsafe flush
+		 * on panic hang.
+		 */
+		if (prio == NBCON_PRIO_PANIC) {
+			ret = true;
+		}
+		break;
+	}
+
+	return ret;
 }
 
 /**
@@ -1672,7 +1683,7 @@ static void __nbcon_atomic_flush_pending(enum pr_flush_reason reason, u64 stop_s
 		if (!(flags & CON_NBCON))
 			continue;
 
-		allow_unsafe_takeover = nbcon_allow_unsafe_takeover();
+		allow_unsafe_takeover = nbcon_allow_unsafe_takeover(reason);
 
 		/*
 		 * Include consoles with unsafe write_atomic() implementations
@@ -1714,9 +1725,7 @@ void nbcon_atomic_flush_pending(void)
  */
 void nbcon_atomic_flush_unsafe(enum pr_flush_reason reason)
 {
-	panic_nbcon_allow_unsafe_takeover = true;
 	__nbcon_atomic_flush_pending(reason, prb_next_reserve_seq(prb));
-	panic_nbcon_allow_unsafe_takeover = false;
 }
 
 /**
-- 
2.47.3

