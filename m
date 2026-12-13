Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135458;
	b=UmePs3oHKLNfH4AenIjT4If/ledUvlQXJRFhtcN29zJoi7UjdU3EHkTkY7OM+LTjJIZL
	 GTbLvsWMyK5snhAvILVZ7EiduWApIdpFYsYnNgyEFfNfAyUwBe+jOdt42JqLHqig7DfQf
	 ZwOxx0ld3eZ1kNpWBXajHJHErZpmW0RSUO7TPzYkQjszAlLBlFcmyksvwnYVt3eq/P7Od
	 CTm1MROmsthPlUHAVmW8WpU5MQztIxNNj6UTKuFqnJwA3FuV4lm0FbGCcVapJcaPxdGeW
	 fcNPdc+Zs2Pca9piNbB9V/aa1804t2Egr9sailGKYhUm1LHCk3LdC559jWghnANKu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135458;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5O74I9T2x/isyIANQP86r77x/udhfZTmjjNffZJx2sA=;
	b=5p6+iXmhVMZ4NOsG28nwG1lqHh7PuEFxxD9YktPESNA9a+V5luKJwTjRU2iAQQ0cVsGT
	 p44o2neBp4n8NRVmywfppgWadiM8BrdxrBIw4GCojv7cTrP7rP/I48GHG9F6VFQUswQ+R
	 y0pu33XF8KexW52h8XAUiTbVwmgYTYJxivgV0bpQqKe7H3HaGrl6vNO53UV8cRSNfhSZc
	 Aof86zuG5MBStRf/ADbUamcnvtXkAXWoi1wK7V3+35lpnJTk/SEsFBu/aYROizMmXHrt4
	 WZXZyD0cZHUJ+JREgR8kWJ1EFJwEJIIYgg/ifh64COG00gsRmHhgFu5CFDbmGVyQK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lmiEJwDp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dUcjno9p;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC001606A33C
	for <printk@lists.linux.dev>; Sun, 13 Dec 2026 04:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC001606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lmiEJwDp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dUcjno9p
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797135450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5O74I9T2x/isyIANQP86r77x/udhfZTmjjNffZJx2sA=;
	b=lmiEJwDp4/v65f2NHKeW9+Ed4lxBJoWu/ASr7x8NtKkOqvsZqlT0D2yqfHAwqY2QWNVa6/
	AFwu8sdJVACtJ86vxsVPfRmpxvkQGeC0xeiatcMegTCchhOI2vPAU824o1hQYm2KTBRtfz
	4XMcFwxO+CbPMKvWUtD5N6YqslHNODVRGNc03AgKr6NR9uXUjiD3FdcJLZ3ROuvYNWpzJu
	0vJCNTtGWMgsXAtuHSsQNZIMt3CZyE68UgxHeuxZinUTbdkxe8U1fmdDKXqV9SL3SXCRGM
	xJIIlZIc84vNcvbS9Ul/ZB5Hf1s0v82XSzVXx+oZ+ZHKNShRFQKV766i/2w93g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797135450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5O74I9T2x/isyIANQP86r77x/udhfZTmjjNffZJx2sA=;
	b=dUcjno9ptPTieCeXUTQrVnV5nMNNmz/w6ck2LpNTMj9RZj+SdWEhLKXJrE1GSWAmT8N0/J
	ei30yke2QJLhZ8Dw==
To: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Breno Leitao <leitao@debian.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: [PATCH printk v5 3/8] printk: Move unsafe takeover check out of console_is_usable()
Date: Sun, 13 Dec 2026 05:19:25 +0106
Message-ID: <20261213041727.551897-4-john.ogness@linutronix.de>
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

Change console_is_usable() to never claim CON_NBCON_ATOMIC_UNSAFE
consoles are usable since that is the normal use case. This allows
moving nbcon_allow_unsafe_takeover() out of console_is_usable().

To support unsafe atomic flushing, provide a variant of
console_is_usable() called console_is_usable_unsafe(). It takes an
additional boolean argument @allow_atomic_unsafe that to specify
if CON_NBCON_ATOMIC_UNSAFE consoles should be considered usable.

__nbcon_atomic_flush_pending() is the only function that enables
unsafe atomic printing by calling nbcon_allow_unsafe_takeover().
Rather that using console_is_usable() to select atomic printing
consoles, use console_is_usable_unsafe().

These changes effectively move the nbcon_allow_unsafe_takeover()
call from console_is_usable() to __nbcon_atomic_flush_pending().

Since __nbcon_atomic_flush_pending() also knows the @reason for
the flush, this opens the door for the unsafe atomic flushing
policy to be enforced in __nbcon_atomic_flush_pending().

No functional change.

Signed-off-by: John Ogness <john.ogness@linutronix.de>
---
 include/linux/console.h | 27 +++++++++++++++++++--------
 kernel/printk/nbcon.c   | 12 ++++++++----
 2 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/include/linux/console.h b/include/linux/console.h
index df23148987eeb..e90aaa913e294 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -611,7 +611,6 @@ extern void nbcon_write_context_set_buf(struct nbcon_write_context *wctxt,
 extern bool nbcon_enter_unsafe(struct nbcon_write_context *wctxt);
 extern bool nbcon_exit_unsafe(struct nbcon_write_context *wctxt);
 extern void nbcon_reacquire_nobuf(struct nbcon_write_context *wctxt);
-extern bool nbcon_allow_unsafe_takeover(void);
 extern bool nbcon_kdb_try_acquire(struct console *con,
 				  struct nbcon_write_context *wctxt);
 extern void nbcon_kdb_release(struct nbcon_write_context *wctxt);
@@ -626,12 +625,11 @@ static inline bool nbcon_is_braille(struct console *con)
 }
 
 /*
- * Check if the given console is currently capable and allowed to print
- * records. Note that this function does not consider the current context,
- * which can also play a role in deciding if @con can be used to print
- * records.
+ * Similar to console_is_usable(), but also allows atomic unsafe consoles if
+ * specified in @allow_atomic_unsafe.
  */
-static inline bool console_is_usable(struct console *con, short flags, bool use_atomic)
+static inline bool console_is_usable_unsafe(struct console *con, short flags, bool use_atomic,
+					    bool allow_atomic_unsafe)
 {
 	if (!(flags & CON_ENABLED))
 		return false;
@@ -647,9 +645,9 @@ static inline bool console_is_usable(struct console *con, short flags, bool use_
 
 			/*
 			 * An unsafe write_atomic() callback is only usable
-			 * when unsafe takeovers are allowed.
+			 * when allowed by the caller.
 			 */
-			if ((flags & CON_NBCON_ATOMIC_UNSAFE) && !nbcon_allow_unsafe_takeover())
+			if ((flags & CON_NBCON_ATOMIC_UNSAFE) && !allow_atomic_unsafe)
 				return false;
 		}
 
@@ -675,6 +673,17 @@ static inline bool console_is_usable(struct console *con, short flags, bool use_
 	return true;
 }
 
+/*
+ * Check if the given console is currently capable and allowed to print
+ * records. Note that this function does not consider the current context,
+ * which can also play a role in deciding if @con can be used to print
+ * records.
+ */
+static inline bool console_is_usable(struct console *con, short flags, bool use_atomic)
+{
+	return console_is_usable_unsafe(con, flags, use_atomic, false);
+}
+
 #else
 static inline void nbcon_cpu_emergency_enter(void) { }
 static inline void nbcon_cpu_emergency_exit(void) { }
@@ -689,6 +698,8 @@ static inline bool nbcon_kdb_try_acquire(struct console *con,
 static inline void nbcon_kdb_release(struct nbcon_write_context *wctxt) { }
 static inline
 bool nbcon_write_context_is_braille(struct nbcon_write_context *wctxt) { return false; }
+static inline bool console_is_usable_unsafe(struct console *con, short flags, bool use_atomic,
+					    bool allow_atomic_unsafe) { return false; }
 static inline bool console_is_usable(struct console *con, short flags,
 				     bool use_atomic) { return false; }
 static inline bool nbcon_braille_try_acquire(struct console *con,
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 01be9d0ebb26e..b3c33955518f4 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1468,7 +1468,7 @@ static bool panic_nbcon_allow_unsafe_takeover;
  * This is also used by console_is_usable() to determine if it is allowed to
  * call write_atomic() callbacks flagged as unsafe (CON_NBCON_ATOMIC_UNSAFE).
  */
-bool nbcon_allow_unsafe_takeover(void)
+static bool nbcon_allow_unsafe_takeover(void)
 {
 	return panic_on_this_cpu() && panic_nbcon_allow_unsafe_takeover;
 }
@@ -1672,11 +1672,15 @@ static void __nbcon_atomic_flush_pending(enum pr_flush_reason reason, u64 stop_s
 		if (!(flags & CON_NBCON))
 			continue;
 
-		if (!console_is_usable(con, flags, true))
-			continue;
-
 		allow_unsafe_takeover = nbcon_allow_unsafe_takeover();
 
+		/*
+		 * Include consoles with unsafe write_atomic() implementations
+		 * when unsafe hostile takeovers are allowed.
+		 */
+		if (!console_is_usable_unsafe(con, flags, true, allow_unsafe_takeover))
+			continue;
+
 		if (nbcon_seq_read(con) >= stop_seq)
 			continue;
 
-- 
2.47.3

