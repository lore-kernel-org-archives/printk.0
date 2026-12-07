Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617518;
	b=I9uB7gSjPC6t0DyzFLLkVOTbqoPtFJM/WRgMiMI0Ss6bzUTXWj9q/THJoz+8YQGA6aDx
	 BokmjEsIODBO3xihyCIzhkl+P3QC4uNH3ChRfg5WYHg4BIOxA2GJtiLcMafAIWGLhY3C5
	 kTgh+9Nml3BaAax9T84RgPPacS6URKFg1u9SxPT8AzXSTzRdXf4DatAnjNiVrwZn44sC5
	 jb6VV0GBWA7oCFbP3h2CmnUG7CYxligVt62yXMxVIGHugxVXQRLuOojaNn/7fsupy1ub4
	 tEyB+cZMUPD728AftAdpBgabw40y3yDElb9A9WOw3ux6EihO6Wc27tElZcYXhkVWQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=JPyv+hf71+1i8JNwvDeIwb5ospJdjmk9zRz4/PuRAzw=;
	b=O57detWhvLGVLdNg4hpo81VELTQfCT0S98/xma92lRe84U2qfINZk0OAPEZcZPi29k4k
	 yIxGAsv7KQZlA5n2in1fkAF9SQzX0poqXnRXNtP3HoYdtjeIQeyPQlJ7RidRRBb912YG5
	 XwCbXetJmNEAvxrvLJutyMMgNfKpwpZKlwkx75vLTNaRYfg97avYtUY9LgjGHNEViCw/B
	 aDTQeCduiEYnNovaMwxIc/q4vybOZK5YP08lCUuNsyfhs/S+N38M44ocsZT2cCo574/Qs
	 twV+48GaDhwNW29tWoucJY14/MY2QkthxZJl4lbHULR12dKaxNSZJ/Jiq5xKdnmgKgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="Fk/Up2i/";
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24670606A31F
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24670606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Fk/Up2i/
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db5e13b0cso2800799d50.3
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617517; x=1797222317; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JPyv+hf71+1i8JNwvDeIwb5ospJdjmk9zRz4/PuRAzw=;
        b=Fk/Up2i//HqZGFgJZcurBcWmatN68UsMbKh2x47PaAHo6hTsdspgYE/78ZBn15TFh2
         kchCaiC0Gg4Ps0e5LDD+zlRqtyIDrXdvc3uMX/Fkwr7sRnkRcqIqFiNmXp5DM0UNwuxN
         Pw892fi4ap8n2uOfeEhUuTJELnzhqrOwruSxU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617517; x=1797222317;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JPyv+hf71+1i8JNwvDeIwb5ospJdjmk9zRz4/PuRAzw=;
        b=rITKEhSUZkz3uYxtxf+Qs03oEvhk9vWoSOvk8MaDwj+2IQ28aF8MsJQbsT8Tg9e937
         r/aiqb4dTMinz9ztq1ht8SK0dwqGUmS5LYn+Yy/50Yi59yUeFQ2hpi9s9ITwjIr1sM1p
         r2nQVnVXjqe1+83rAq9Ja3uWAjaJIaaPPnCPCwPY3vD/QK2wZ3j1od9drGAxVEYbphu8
         AqKhJwDELnkm+F3r3+soCqVI2ZpbudMdra8CcpQfHbiQypcMF98bMxc8xzinVQ5qChYp
         cF5EUbcm7r3mPJ8MV0R/bwCcgT5tuQp2c/2evCuEE6/+2LcGa+ld0kuPHO2uGnaQpU4L
         NTLA==
X-Forwarded-Encrypted: i=1; AL+hErEdnd0FTQXk1V0mTbpRuE/xu7RyEsHaS0cKEAFprahCxoITVVpSxcBHSND4sSks4LZ52CopAac=@lists.linux.dev
X-Gm-Message-State: AB4q+uGIeAyHNBRlyWS3ce8sWLzqu5Fh/rA8y1/eYY51JXsb5iBXMlVe
	i8o4q74JQyB2zrdKQA3I3phiV1KrqkPqPj39AiaBujfvYOH6hchTCsCTSXKYZCcXBjU=
X-Gm-Gg: AZFdTZe/3aJG8+b5OR0iyK4fMajjMSnAZRqpeq/ma2f0wJWdWKdG9TOn7MokhS1oQwP
	zJFR+VIDM8ayoninXVUQYmreDqVINiJWJDvtQsbIzxOCnGEsZnL19M48p0UWJzOYAYP2FPjA2xf
	u7enZK0Zxx+IJm3aqQsMjYqcQk3loixxVmKq9zEXq/CXTi5jEN3bNxYACTJD6CVA4V4GSgcZubR
	Yt7hvTGoTXXAMokWkT7z4o75lYcLyR4rfq8KoaypM3GLwq8GXPRnF7psyTeR3Ki1UHZgzVvlqg8
	cwj1Kws9s4HV1nhMbeQsH9gnS/Ml23wlpuAUjB5gQfFSnjn+jsTL4ZF5L/l75rRFlEar6zO7vAn
	RsUS39jkWXFlBiSc4gCrxJbJRhubx/bY6aJayl7AtITPGM5u9TxgCPRNYSwXG2su74TrmiwvOSr
	gc9AGiAYMxzVGt5WLE3i02bRXL45/5UCa1I60DfIxdBeQ0FLi6iYkbTLnkzoAMY9hD49Nt5IYNg
	TKjGUTsMapp1P3XmsqEnbpRXN6hOyM9pqVzgRB8+wdKlZU0vQqk2VcR0PlwCafP7rkpDygIBY4h
	Lg50Q1XoWsm2pPDMGpMWc+Up/J2bJLwjdnCRF+3STAWcwaYmKJgoQNWxdhbGqs4gmj6V1tqg6C7
	ZUjdDbrZAInGLXicW1MU6GVY6jz53bDZTYkydEml5ANS+QNFjWdnN/c2BBUypKLyO4j2OOMZST4
	QWT0iTLPVt+g/CzOn4bih0CTJdMkRshLCD1CPpB/0xVtoswGM7OF8WdySb+QlpwR1dC3VC49IGD
	Q7DZEMjf/fgC9QRcD2rb7A=
X-Received: by 2002:a05:690e:4401:b0:67d:bb89:acba with SMTP id 956f58d0204a3-67f724501e0mr2178337d50.74.1796617517251;
        Sun, 06 Dec 2026 20:25:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm3995528d50.4.2026.12.06.20.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:16 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:13 -0800
Message-ID: <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 06/18] printk: Introduce per-console loglevel support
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

Implement the logic to determine which loglevel should be used for
message filtering on each console.

The effective loglevel for a console is determined by a hierarchy of
controls:

1. ignore_loglevel (highest priority), which prints all messages
   regardless of level, overriding both global and per-console settings.

2. The per-console loglevel. If set to a valid value (> 0), the console
   uses this level instead of the global console_loglevel.

3. Global console_loglevel (fallback). This is used when per-console
   loglevel is not set.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/internal.h | 10 +++++
 kernel/printk/nbcon.c    |  4 +-
 kernel/printk/printk.c   | 87 +++++++++++++++++++++++++++++++++++++++-
 3 files changed, 99 insertions(+), 2 deletions(-)

diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 96524aa2ae69..9e26a9b9b121 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -14,6 +14,16 @@ int devkmsg_sysctl_set_loglvl(const struct ctl_table *table, int write,
 #define printk_sysctl_init() do { } while (0)
 #endif
 
+enum loglevel_source {
+	LLS_GLOBAL,
+	LLS_LOCAL,
+	LLS_IGNORE_LOGLEVEL,
+};
+
+enum loglevel_source
+console_effective_loglevel_source(int con_level);
+int console_effective_loglevel(int con_level);
+
 #define con_printk(lvl, con, fmt, ...)				\
 	printk(lvl pr_fmt("%s%sconsole [%s%d] " fmt),		\
 		(con->flags & CON_NBCON) ? "" : "legacy ",	\
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index a27db513a620..93db0c6a931c 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -982,6 +982,7 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 	struct nbcon_context *ctxt = &ACCESS_PRIVATE(wctxt, ctxt);
 	struct console *con = ctxt->console;
 	bool is_extended = console_srcu_read_flags(con) & CON_EXTENDED;
+	int con_level = console_srcu_read_loglevel(con);
 	struct printk_message pmsg = {
 		.pbufs = ctxt->pbufs,
 	};
@@ -1014,7 +1015,8 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 	if (!nbcon_context_enter_unsafe(ctxt))
 		return false;
 
-	ctxt->backlog = printk_get_next_message(&pmsg, ctxt->seq, is_extended, console_loglevel);
+	ctxt->backlog = printk_get_next_message(&pmsg, ctxt->seq, is_extended,
+						console_effective_loglevel(con_level));
 	if (!ctxt->backlog)
 		return nbcon_context_exit_unsafe(ctxt);
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 87c1962ae8ba..98d1a0e36606 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1285,6 +1285,90 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(ignore_loglevel,
 		 "ignore loglevel setting (prints all kernel messages to the console)");
 
+/**
+ * is_valid_per_console_loglevel - Check if a loglevel is valid for per-console
+ *
+ * @con_level: The loglevel to check
+ *
+ * Per-console loglevels must be strictly positive (> 0). A console at level 0
+ * would not print even KERN_EMERG messages, so 0 is treated as unset, like -1
+ * (LOGLEVEL_DEFAULT), and means use the global console_loglevel.
+ *
+ * Return: true if con_level is a valid per-console loglevel (> 0), false
+ * otherwise
+ */
+static bool is_valid_per_console_loglevel(int con_level)
+{
+	return (con_level > 0);
+}
+
+/**
+ * console_effective_loglevel_source - Determine the source of effective loglevel
+ *
+ * @con_level: The console's per-console loglevel value
+ *
+ * This function determines which loglevel authority is in effect for a console,
+ * based on the hierarchy of controls:
+ *
+ * 1. ignore_loglevel (overrides everything - prints all messages)
+ * 2. per-console loglevel (if set and not ignored)
+ * 3. global console_loglevel (fallback)
+ *
+ * Return: The loglevel source (LLS_IGNORE_LOGLEVEL, LLS_LOCAL, or LLS_GLOBAL)
+ */
+enum loglevel_source
+console_effective_loglevel_source(int con_level)
+{
+	if (ignore_loglevel)
+		return LLS_IGNORE_LOGLEVEL;
+
+	if (is_valid_per_console_loglevel(con_level))
+		return LLS_LOCAL;
+
+	return LLS_GLOBAL;
+}
+
+/**
+ * console_effective_loglevel - Get the effective loglevel for a console
+ *
+ * @con_level: The console's per-console loglevel value
+ *
+ * This function returns the actual loglevel value that should be used for
+ * message filtering for a console, taking into account all loglevel controls
+ * (global, per-console, and ignore_loglevel).
+ *
+ * The effective loglevel is used to determine which messages get printed to
+ * the console. Messages with a numerically lower loglevel than the effective
+ * level are printed.
+ *
+ * Return: The effective loglevel value to use for filtering
+ */
+int console_effective_loglevel(int con_level)
+{
+	enum loglevel_source source;
+	int level;
+
+	source = console_effective_loglevel_source(con_level);
+
+	switch (source) {
+	case LLS_IGNORE_LOGLEVEL:
+		level = CONSOLE_LOGLEVEL_MOTORMOUTH;
+		break;
+	case LLS_LOCAL:
+		level = con_level;
+		break;
+	case LLS_GLOBAL:
+		level = console_loglevel;
+		break;
+	default:
+		pr_warn("Unhandled console loglevel source: %d", source);
+		level = console_loglevel;
+		break;
+	}
+
+	return level;
+}
+
 static bool suppress_message_printing(int level, int con_eff_level)
 {
 	return (level >= con_eff_level && !ignore_loglevel);
@@ -3148,6 +3232,7 @@ struct printk_buffers printk_shared_pbufs;
 static bool console_emit_next_record(struct console *con, bool *handover, int cookie)
 {
 	bool is_extended = console_srcu_read_flags(con) & CON_EXTENDED;
+	int con_level = console_srcu_read_loglevel(con);
 	char *outbuf = &printk_shared_pbufs.outbuf[0];
 	struct printk_message pmsg = {
 		.pbufs = &printk_shared_pbufs,
@@ -3157,7 +3242,7 @@ static bool console_emit_next_record(struct console *con, bool *handover, int co
 	*handover = false;
 
 	if (!printk_get_next_message(&pmsg, con->seq, is_extended,
-				     console_loglevel))
+				     console_effective_loglevel(con_level)))
 		return false;
 
 	con->dropped += pmsg.dropped;
-- 
2.56.1

