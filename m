Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135460;
	b=kYWZrzIc1FklIP86Shl1QSBE7xnrm9yabhzAPEF14YrxyPooI22A4SSlVJHOMVhvimk9
	 8b4EguLalyZ+cg9D8/9dwjn0uHPmMoe7399r57Wmms/wNGtFTFJ/3QGyx82Z9zFvq0oVM
	 eL5PmDKuFG9JrFC0OscjbEnqoqQ83QQXISnj1ISzkdIj9E+UXBDXnt+d8MGzimqjcrgSI
	 qFgmitAzumFbZZk21unztLKZgGAPcK/TdhwCuc15sIlYi6pPiN1UrSCEeWMvY4xk16O5d
	 Xdgc9k1xHZsOVjKHI5CYvJH/lIb0JAe6/lrhSwyt3bNMYy7gIORwQj6y/ySBI/YjE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135460;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lgD+c0QToA8+llI+/t7EGXCMXt6dZxIr7WUFNDeW15c=;
	b=zs9ac04HyxXecab06Nl6TM/nIpL3Yt8T3g/rQpbU6G9Ybj2qpsFtioUFKMJld3SJ9bs8
	 /+e92JjneeTm7wbpqJfqowspJWhztrI5F8sTjFQqKvfMYxCV00FU+E7Ed37uiE/pd4o2a
	 NxgTAL5kw9lSt0YhEw4huNWdKcso0G4Gs0vvMV24CkhFm5+6JGeddTD8lupY44o4f/9vp
	 rTVdZNbPny8EIZPJArWNmYKKRCYZbOvzgJLgY7jz+hEpm/MhfmCBKIiDXrTe2OJg31EJm
	 MyeQwQNsnfMZTVeA6GlyP0WMP+OqR2cs60KMTZecNKUEMsjexoWss6xFJB3J0vFzXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qLW7pnCL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wSYF4P3z;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D0F606A6A8
	for <printk@lists.linux.dev>; Sun, 13 Dec 2026 04:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D0F606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qLW7pnCL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wSYF4P3z
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797135451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lgD+c0QToA8+llI+/t7EGXCMXt6dZxIr7WUFNDeW15c=;
	b=qLW7pnCLzIaMha1kpqaYlfblBhwRKpw3eyuMzYuuA+b+uCGC2tCim8jFlimbqK2yTAOuZp
	3GRIox1ZG4HKRsq0P88SavCcJCPMePWIvsIjnmkBaL4OjIlkPaT+LiEI54qFQgVFfMJehP
	glec4OQcpffw02f1r98znW9zD+pGEZSuo2XsNxYpE9mC+abDJAVAbrqkS8k9OJSdQDJ6xT
	bLf7BhP9q8m7T7bP8nME5Qnj+8IJI8+GDq/faXo1L5RXhlmCpQ58QIOG5GprTDC50fnfL5
	o35bwDJ6F5bQkqIsMYuFab++OVOg1+/587plo1X7BRDcGtLBNOhxFqkRB9ZQEA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797135451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lgD+c0QToA8+llI+/t7EGXCMXt6dZxIr7WUFNDeW15c=;
	b=wSYF4P3zv9f4k6bAK+o1y2GHbo5expVYMVso3hJMN3rAkdhSZzQlxU4WuAfpBhjtH6ly/C
	eHs9BHXuaQAU9hAA==
To: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Breno Leitao <leitao@debian.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: [PATCH printk v5 6/8] console: Support unsafe flushing for panic/emergency restarts
Date: Sun, 13 Dec 2026 05:19:28 +0106
Message-ID: <20261213041727.551897-7-john.ogness@linutronix.de>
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

Introduce a new nbcon-specific console field @unsafe_flush_policy
to store the unsafe flush policies for a console. The policies are
represented by bits, specified by enum nbcon_unsafe_flush_policy.

Define unsafe flush policies for:

	panic+restart: This is for kexec and reboot from panic.

	emergency+restart: This is for emergency_restart() when in
				the emergency state.

Define a new flush type:

	PR_FLUSH_REASON_RESTART: Flushing before kexec and reboot.

Implement the policy check within nbcon_check_unsafe().

Signed-off-by: John Ogness <john.ogness@linutronix.de>
---
 include/linux/console.h | 19 +++++++++++++++++++
 include/linux/printk.h  |  3 +++
 kernel/printk/nbcon.c   | 15 ++++++++++++---
 3 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/include/linux/console.h b/include/linux/console.h
index e90aaa913e294..e665095aafaf8 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -194,6 +194,22 @@ enum cons_flags {
 	CON_NBCON_ATOMIC_UNSAFE	= BIT(9),
 };
 
+/**
+ * enum nbcon_unsafe_flush_policy - Unsafe atomic flush policy flags
+ * @NBCON_UF_POLICY_PANIC_RESTART:	In panic, unsafe flush before kexec
+ *					or reboot.
+ * @NBCON_UF_POLICY_EMERGENCY_RESTART:	Unsafe flush before emergency restart.
+ *
+ * NBCON unsafe atomic flushing always occurs at the end of panic() before
+ * the kernel enters an infinite loop. Users may choose to perform unsafe
+ * flushing for additional kernel ending scenarios in order to increase the
+ * chances of seeing console messages, even if it is not safe to do so.
+ */
+enum nbcon_unsafe_flush_policy {
+	NBCON_UF_POLICY_PANIC_RESTART		= BIT(0),
+	NBCON_UF_POLICY_EMERGENCY_RESTART	= BIT(1),
+};
+
 /**
  * struct nbcon_state - console state for nbcon consoles
  * @atom:	Compound of the state fields for atomic operations
@@ -326,6 +342,7 @@ struct nbcon_write_context {
  * @data:		Driver private data
  * @node:		hlist node for the console list
  *
+ * @unsafe_flush_policy: Unsafe atomic flush policy. See nbcon_unsafe_flush_policy
  * @nbcon_state:	State for nbcon consoles
  * @nbcon_seq:		Sequence number of the next record for nbcon to print
  * @nbcon_device_ctxt:	Context available for non-printing operations
@@ -461,6 +478,8 @@ struct console {
 	 */
 	void (*device_unlock)(struct console *con, unsigned long flags);
 
+	unsigned int		unsafe_flush_policy;
+
 	atomic_t		__private nbcon_state;
 	atomic_long_t		__private nbcon_seq;
 	struct nbcon_context	__private nbcon_device_ctxt;
diff --git a/include/linux/printk.h b/include/linux/printk.h
index 3d24ecf6b2cab..b924764fd5572 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -148,6 +148,8 @@ struct dev_printk_info;
 /**
  * enum pr_flush_reason - Reason for a flush
  * @PR_FLUSH_REASON_RUNTIME:	A flush while the kernel is running
+ * @PR_FLUSH_REASON_RESTART:	The kernel is ending, but another instance
+ *				should follow (reboot, kexec)
  * @PR_FLUSH_REASON_HANG:	The kernel is ending and will enter an
  *				infinite loop
  *
@@ -156,6 +158,7 @@ struct dev_printk_info;
  */
 enum pr_flush_reason {
 	PR_FLUSH_REASON_RUNTIME,
+	PR_FLUSH_REASON_RESTART,
 	PR_FLUSH_REASON_HANG,
 };
 
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 396fe87b309ef..7eaaeb37a3661 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1461,8 +1461,9 @@ enum nbcon_prio nbcon_get_default_prio(void)
 
 /**
  * nbcon_check_unsafe - Check if unsafe console usage is allowed for a
- *			specified reason
+ *			specified console and reason
  *
+ * @con:			The console to check
  * @reason:			The reason for the unsafe usage
  * @allow_unsafe_takeover:	True, when unsafe hostile takeovers are
  *				allowed (output)
@@ -1472,9 +1473,11 @@ enum nbcon_prio nbcon_get_default_prio(void)
  * In addition, @allow_unsafe_takeover is set to true when it is allowed
  * to perform unsafe hostile takeovers. Otherwise it is set to false.
  */
-static bool nbcon_check_unsafe(enum pr_flush_reason reason, bool *allow_unsafe_takeover)
+static bool nbcon_check_unsafe(struct console *con, enum pr_flush_reason reason,
+			       bool *allow_unsafe_takeover)
 {
 	enum nbcon_prio prio = nbcon_get_default_prio();
+	int uf_policy = con->unsafe_flush_policy;
 	bool ret = false;
 
 	*allow_unsafe_takeover = false;
@@ -1483,6 +1486,12 @@ static bool nbcon_check_unsafe(enum pr_flush_reason reason, bool *allow_unsafe_t
 	case PR_FLUSH_REASON_RUNTIME:
 		/* Never unsafe flush during runtime. */
 		break;
+	case PR_FLUSH_REASON_RESTART:
+		if (prio == NBCON_PRIO_PANIC)
+			ret = (uf_policy & NBCON_UF_POLICY_PANIC_RESTART);
+		else if (prio == NBCON_PRIO_EMERGENCY)
+			ret = (uf_policy & NBCON_UF_POLICY_EMERGENCY_RESTART);
+		break;
 	case PR_FLUSH_REASON_HANG:
 		/*
 		 * Always unsafe flush and allow hostile takeover
@@ -1698,7 +1707,7 @@ static void __nbcon_atomic_flush_pending(enum pr_flush_reason reason, u64 stop_s
 		if (!(flags & CON_NBCON))
 			continue;
 
-		allow_unsafe = nbcon_check_unsafe(reason, &allow_unsafe_takeover);
+		allow_unsafe = nbcon_check_unsafe(con, reason, &allow_unsafe_takeover);
 
 		/*
 		 * Include consoles with unsafe write_atomic() implementations
-- 
2.47.3

