Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798072;
	b=fD2wyuL6fIL/ordP9z/cFXlgyfmm01Fd6yxor/fiGcF4kr7Uptr9DY4i8c6lkuzmlgK4
	 /7qgcpZfsgXMLo+OUvYFW2wYxto9eWcYC7ZfBq4mrBqAMvNwP12LY55Cb4eKuMCuhUd6X
	 aTvKeltvFvTMj9BITkuXGKOdJsDTuBf4/4fKKDA1cNSuLaKm91JnO0MHu7rGoACFPiBYx
	 25Jt/OYXqGpJyGjovFT4nx5L0AXaeIA9tLcoTrhAI1vBYQJTbRBbbMASjkpil3Gk1cRT0
	 HD4PmsNh8+ZFZZaoO6ZBY1w7oFijprDs2sm7yEzg/DbLEpRfId1p3xIxS19LTj7EebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
	b=Y/H7IgIjDW5JAeR2MW7vMYbU7MojdtwUNBYUmjP82i2kpfYZ7HUAgIFzQY1GTw+s8RiI
	 EyeW0u5T7syl5VfzypSUjaFtZ5jGDMMJaDk1jtU2i3H/+ZQKSUSfoNG81bQ3MzyyiCYAo
	 yV4pU2WHrmlrmjNoJajt8FC3nhBenP5HeM+4STyLzzpGoJluKmAYoWTnv3DhRYKz/FR/i
	 IwJdKeoyzhp00eR0LDM1WIPzNKtSKKbsTgu+39g2CD7m7w63GRElXeRRqvIjgNcGCsmtl
	 jNbxtbxVqyDukDndO1P5GiWt4Ns+zp1ld1C0MBcZhN1Rew9Z1QjOvB/Vqcu/4Hi4nEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lx6iuzAg;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D1E606A336
	for <printk@lists.linux.dev>; Sun, 20 Dec 2026 20:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D1E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lx6iuzAg
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso7035305e9.0
        for <printk@lists.linux.dev>; Sun, 20 Dec 2026 12:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797798070; x=1798402870; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
        b=Lx6iuzAgEG0o5eQb8ZBxTkCcEqvlNiKWkGDsWRhAXz0DB24sh5YYlUx0xOSeo2+Tn0
         lUu1HF4ZUCjdkQHusO5xq2W93HSa08VDga0wWSexlfODhU0tihJOtaswm+OjCshNvHot
         /u0ucw2Govb0D0kuYqWcMGtSI31Nq3HeucW1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797798070; x=1798402870;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
        b=UIsRo9crB54jeu6s1y3FiqbiX1QwS8BNNzvaJbhHX2KOCpoxc31a2WTGfndreNpl6+
         bqYGy1kGDRgrRI6/Al1BMJ4JVNZvFn/A+CNceQVdwNjd18QU1SHiD8vzgI6lJkmRnp6F
         9nA/VkAeoRQWeYR3VyGWhA+vrER7EmsU5+dZn+ExdOn0LIwSt0igoHWLVSPoNzH/cIio
         G9t34kEZ8buuLVHmGKa+byTY7L/bW7dCFo3DamLazkLptTLB9EJoQJSmPPT9d7g3+f7t
         xYYdA9Nf7LdRt61rNi3J1e5oAFPbvjC1kWrx0cjae44NYoafCKz4hYXZC2ebPBEVtRCJ
         f4lw==
X-Forwarded-Encrypted: i=1; AL+hErG+bx6tNzjEeMjoJNBQQ65/zmk5jIWY9Ok25lJ0eNwgXBse/JKBSwSHQYdGFAKMDUog0r7+7EE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFc/rKyuAd7BSDaI0By8Djk1Oux+gSvLJgbwjZY8bVF5vjtVOXj
	lBlM1XFjLgkIcWXeboTKyCv18xUTgeNqMP3LI9YOVwT6rEUQ8rnGA50NwjMZ05NiVc0=
X-Gm-Gg: AZFdTZf8yDHbqkwwfJIu2WSuvswmQb4oZaFMzGpVa1JhAyZalxjt+d9L82XDpAmeHHQ
	xUgBlH200YUjIKMSqQMOYFvnp7BRTVuDwlPmGJOAxsvvgZPrmsLvt8zmGGWt+Z8/kMZGmODD6z5
	h4QS2z/vViclw09kuUjYGlkxGD/1lgAE9GDKMDxa+VfaxK27aLyeCsJmY9F+k81ouShMTYVfUTi
	4ScR0zA5aHNyYNwozHLtjRiKud894LtIQnPs9YawwQA+nHdlf5ezQRPy45PiLkniiJ3KWlzXjy5
	F6TCR6EAMkn1A3HsiV8kTS1UPyxkol3hIAPts62is7kDXUk4jGS+N1Uf4+4ewS8xuNldtKvT9ta
	PeQVn5svRZYZ1PuUrTkm1Izs7WbfZEjOnSEbTgXET+RgcLa/TR3eEthX71hzgZFhQSEbngj2++m
	hT9FwgwS4ftpx8sE4cbyWcNeMLfRvDUwRti21sDj/LolEnAmU2XuJOt1VuzRht1qFfrhHvTCCIc
	zNHs4B10mlPCwVTdiL6tR+YpBCS++UmJ9nFACSz5AmhWwdchV3zH9R/zEoJPAWk00r068zTBM/G
	KCK9MOLJazF+VsF0Itepzg8lUYXZSSHboihDjdCb2CUTod2Z3nXEw7gyDISUqXzZcBpH9gKKoMS
	WwLTVfWwmi4Vnu+Lm1qUfhyBgCqF4cXsG80akoTLgE2C//xeltjwQ4vmpITVtqyzS6hXcISxYt4
	cWuk4N4gF0qouNyxHVnXC/jFl3HzrGt7VYrz/Z1M5QJsrNTwKvBl//2aEPQq/V1CwkJefC16dRb
	ByubBo0eBgVWOuUNMSFiS2RrAjfZBimjIrNx44EotMMm+UXtPeK7jA233tvVyPh
X-Received: by 2002:a05:600c:348e:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdb7835866mr50071415e9.26.1797798069725;
        Sun, 20 Dec 2026 12:21:09 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm150590595e9.15.2026.12.20.12.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 12:21:07 -0800 (PST)
Date: Sun, 20 Dec 2026 12:21:05 -0800
From: Chris Down <chris@chrisdown.name>
To: pmladek@suse.com, john.ogness@linutronix.de
Cc: rostedt@goodmis.org, senozhatsky@chromium.org, printk@lists.linux.dev,
	leitao@debian.org, andriy.shevchenko@intel.com,
	gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: [PATCH v3] proc: consoles: Stop repeating the last console when the
 list changes between reads
Message-ID: <d4e2883c66228a2b4e0320d4b9c82501a4b730af.1797798034.git.chris@chrisdown.name>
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
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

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

So instead, let's find the place again by a key rather than by counting.

register_console() puts a new console either at the head of the list or
right behind it. So let's give each console a new, higher list_id the
first time it goes behind the head, and have a reader show the head and
then the rest from the highest list_id down. A reader then only has to
remember the list_id below which consoles are still to be shown, and
which console it showed as the head.

Consoles registered while a reader is partway through the list are
completely ignored. Once it has reached the end, further reads return
nothing until it reads from the start again.

Fixes: 23308ba54dcd ("console: add /proc/consoles")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
v3:

- Keep a console's list_id when it is moved behind the head again, as a
  reader which hadn't shown it yet would skip it (Sashiko)
- Show the consoles by list_id instead of in list order, since the two
  can now differ

v2: Don't use show() only (Andy)

v2 at https://lore.kernel.org/r/16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name

 fs/proc/consoles.c      | 70 ++++++++++++++++++++++++++++++++++++-----
 include/linux/console.h |  3 ++
 kernel/printk/printk.c  | 13 ++++++++
 3 files changed, 78 insertions(+), 8 deletions(-)

diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
index b7cab1ad990d..ca36b1372020 100644
--- a/fs/proc/consoles.c
+++ b/fs/proc/consoles.c
@@ -68,11 +68,46 @@ static int show_console_dev(struct seq_file *m, void *v)
 	return 0;
 }
 
+/*
+ * The console shown as the head may be behind another head by now, hence
+ * @head_id. @in_order only holds until the lock is dropped.
+ */
+struct consoles_iter {
+	u64 bound;
+	u64 head_id;
+	bool in_order;
+};
+
+static bool c_pending(const struct consoles_iter *iter,
+		      const struct console *con)
+{
+	return con->list_id && con->list_id != iter->head_id &&
+	       con->list_id < iter->bound;
+}
+
+static struct console *c_find(struct consoles_iter *iter)
+{
+	struct console *con, *next = NULL;
+	u64 last = U64_MAX;
+
+	iter->in_order = true;
+	for_each_console(con) {
+		if (!c_pending(iter, con))
+			continue;
+		if (con->list_id > last)
+			iter->in_order = false;
+		last = con->list_id;
+		if (!next || con->list_id > next->list_id)
+			next = con;
+	}
+
+	return next;
+}
+
 static void *c_start(struct seq_file *m, loff_t *pos)
 	__acquires(&console_mutex)
 {
-	struct console *con;
-	loff_t off = 0;
+	struct consoles_iter *iter = m->private;
 
 	/*
 	 * Hold the console_list_lock to guarantee safe traversal of the
@@ -80,19 +115,37 @@ static void *c_start(struct seq_file *m, loff_t *pos)
 	 * place to store the SRCU cookie.
 	 */
 	console_list_lock();
-	for_each_console(con)
-		if (off++ == *pos)
-			break;
 
-	return con;
+	if (*pos)
+		return c_find(iter);
+
+	iter->bound = U64_MAX;
+	iter->head_id = 0;
+	return hlist_entry_safe(console_list.first, struct console, node);
 }
 
 static void *c_next(struct seq_file *m, void *v, loff_t *pos)
 {
+	struct consoles_iter *iter = m->private;
 	struct console *con = v;
+	struct console *next = con;
+
+	if (*pos)
+		iter->bound = con->list_id;
+	else
+		iter->head_id = con->list_id;
+
+	if (*pos && iter->in_order) {
+		hlist_for_each_entry_continue(next, node)
+			if (c_pending(iter, next))
+				break;
+	} else {
+		next = c_find(iter);
+	}
 
 	++*pos;
-	return hlist_entry_safe(con->node.next, struct console, node);
+	iter->bound = next ? next->list_id + 1 : 0;
+	return next;
 }
 
 static void c_stop(struct seq_file *m, void *v)
@@ -110,7 +163,8 @@ static const struct seq_operations consoles_op = {
 
 static int __init proc_consoles_init(void)
 {
-	proc_create_seq("consoles", 0, NULL, &consoles_op);
+	proc_create_seq_private("consoles", 0, NULL, &consoles_op,
+				sizeof(struct consoles_iter), NULL);
 	return 0;
 }
 fs_initcall(proc_consoles_init);
diff --git a/include/linux/console.h b/include/linux/console.h
index df23148987ee..3829c4a4ef60 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -325,6 +325,8 @@ struct nbcon_write_context {
  * @dropped:		Number of unreported dropped ringbuffer records
  * @data:		Driver private data
  * @node:		hlist node for the console list
+ * @list_id:		Set when the console first goes behind the head of the
+ *			console list, and 0 until then
  *
  * @nbcon_state:	State for nbcon consoles
  * @nbcon_seq:		Sequence number of the next record for nbcon to print
@@ -353,6 +355,7 @@ struct console {
 	unsigned long		dropped;
 	void			*data;
 	struct hlist_node	node;
+	u64			list_id;
 
 	/* nbcon console specific members */
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..892db158f6e0 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -98,6 +98,8 @@ HLIST_HEAD(console_list);
 EXPORT_SYMBOL_GPL(console_list);
 DEFINE_STATIC_SRCU(console_srcu);
 
+static u64 console_list_id;
+
 /*
  * System may need to suppress printk message under certain
  * circumstances, like after kernel panic happens.
@@ -4041,6 +4043,13 @@ static u64 get_init_console_seq(struct console *newcon, bool bootcon_registered)
 #define console_first()				\
 	hlist_entry(console_list.first, struct console, node)
 
+static void console_set_list_id(struct console *con)
+{
+	lockdep_assert_console_list_lock_held();
+	if (!con->list_id)
+		con->list_id = ++console_list_id;
+}
+
 static int unregister_console_locked(struct console *console);
 
 /*
@@ -4185,6 +4194,7 @@ void register_console(struct console *newcon)
 	 * Put this console in the list - keep the
 	 * preferred driver at the head of the list.
 	 */
+	newcon->list_id = 0;
 	if (hlist_empty(&console_list)) {
 		/* Ensure CON_CONSDEV is always set for the head. */
 		newcon->flags |= CON_CONSDEV;
@@ -4193,9 +4203,11 @@ void register_console(struct console *newcon)
 	} else if (newcon->flags & CON_CONSDEV) {
 		/* Only the new head can have CON_CONSDEV set. */
 		console_srcu_write_flags(console_first(), console_first()->flags & ~CON_CONSDEV);
+		console_set_list_id(console_first());
 		hlist_add_head_rcu(&newcon->node, &console_list);
 
 	} else {
+		console_set_list_id(newcon);
 		hlist_add_behind_rcu(&newcon->node, console_list.first);
 	}
 
@@ -4399,6 +4411,7 @@ void console_force_preferred_locked(struct console *con)
 
 	/* Only the new head can have CON_CONSDEV set. */
 	console_srcu_write_flags(cur_pref_con, cur_pref_con->flags & ~CON_CONSDEV);
+	console_set_list_id(cur_pref_con);
 	hlist_add_head_rcu(&con->node, &console_list);
 }
 EXPORT_SYMBOL(console_force_preferred_locked);

base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

