Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763756;
	b=hcvhckylagxz5fyDtCgYRdLIM6XT67C7xWirwPWFtvQOwFRotal7kwsbuo77LAEwxT5V
	 doeGq5hdxehMCBevxrAEl2sOEg/5VG+Xnm6nQ6/KEUwVuCBpzpSJwwpZ4ExG0ZoL0wep8
	 l+gKGeBe24IlNd3g0FNIlNaX7smo9z8/1rcU0Fg3WzUpjgE9Tgp/leoa5sbWi3MXDnwmy
	 jmCrUwBSY09DetFLhTawORvoivZszVwwSnj7Xx/T49hSU1RO5tZKF4+AFBwrTyTH2lVj0
	 LHCl1nb9CsQfBl+4cjbLTA8Jc2egBV4BPBxZ+cKGG71+T5Ms7Yk/uXmI3IsgBb/al6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=gbAWVg3OXENTdiMcG/KIROHDo3kAO03Y3lcTNOiXQzQ=;
	b=2k/r9vFNfIXR44FTroTD3mB/tuBgKNbDNA5YhXODTCkS3TBBg2OQ5mdjpXDtnx39XtXR
	 F7fT4A2Ha+Kj8p9zyt43rY42qlErnWyPi2XAoVdFQDMMpoWjKn1PXSTTDKBxFf7Ae5q5B
	 LUySxAadIVMtZ2fSVKBLv9ciaxaeJZtmSIOhw3DCRRiElP8E8Neiopos0IRDnF8GzdeiQ
	 Z5QBvb/MjCH/C9Dzr1BL5YM6wr8SedYSTxrrPil6n8ap627F/atW2aTUtc16YVndXtgVe
	 jWIuf4kDOkhV97BBOBYmbJiOz3EnSXGwtlJ+m2xGlmPdtru68qyeOOFV82z6lktFuoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qFn8dnrC;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5157E606A32F
	for <printk@lists.linux.dev>; Tue,  8 Dec 2026 21:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5157E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qFn8dnrC
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so30319137.2
        for <printk@lists.linux.dev>; Tue, 08 Dec 2026 13:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796763754; x=1797368554; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gbAWVg3OXENTdiMcG/KIROHDo3kAO03Y3lcTNOiXQzQ=;
        b=qFn8dnrCIIJzn9fmBBqA4jQDIBfyut8GipO48m3EqGgIC3ZUk2KGCbEyD8/0UeUPuK
         7sfizZ2N+/DSCyRaUh/rn6KhlgAD3i0TNDH3JLFdwjnSHjSXrkhEAJLbA/lIW5vTcszI
         tl8nSKTmcXiOnUjqTVLtK4JQtnq9T/8VRJOl8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763754; x=1797368554;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gbAWVg3OXENTdiMcG/KIROHDo3kAO03Y3lcTNOiXQzQ=;
        b=gR1a2E4BKAv19jV7ugROBeKOzGTuXQgX4qYyH+TYbc1ZHt24dtlPplakpjeiu03zYp
         59/s3v7HNvsRuZwz/DEjbsLmr9BFjsbN0oOF6VqNJoi8f/nqYbgpVf0zCfCwdC9EJTcq
         nBv65hjOVHLmiGhC4UF6BltuJq0T7JkDy6Lj1u3xCx97D2rsodtwITtNgBVUc98nng0e
         7FB+kFiiGJ1y4pyvgQUjPukvxjcgaZRBymhT8lTHYh25yRCOogTR5mX/WnMxRPoOgbls
         A6/486xWAtKoUi3lC4/KBdEpYHQtmlFdn/lZx6qSyHSz1xyOri1asoZONYLM2A73qUgf
         maBg==
X-Forwarded-Encrypted: i=1; AL+hErE0dp0IC8+AJo/YpSs01UiBc5y0Ded5A7ZKpbcTA5m2Kx+sFdslDv/2rA6Q8WQtWnG8Nwg+vxU=@lists.linux.dev
X-Gm-Message-State: AB4q+uF7JYDhv0N68veOniP4XIAEPDJa1tX0zrP57hiQHpWmRrLTZlQ0
	2M8QR+tmZ1lH7hYQPhe117GgBtldFrniYah9wqL73iJqoEHnehEUeSZac0v5iy592wNbgPCQVsE
	ewXa8RCYya835WdE=
X-Gm-Gg: AZFdTZflwf5Xuh/Z5x0kOhZHTUDnfvuAT1CtOjT986w/LU/uYLAot5XH90EB88BYczl
	ghJqAnlv/T43pAbRS/tu5ERIeNXJCpnNcVxYGMhZyTh6UO0QoBF2S9yRnLkohFO4WneaY/wQ8S+
	Pb1Iyz8bYk+o4pTqKqQ97GIuul4PKUqEz0CmlyBUfNMa7SHk+T6W6L/QZizx7jPelMfjBqk6Gk1
	RpJS4iLZ4po1zRVTswu3ZCcJR5Ku9nkLRszR5mJoT2/qxkwlwIxpSMz/b/b+BTvIEFcoBYVZapb
	FBnCk5sBBYOUgJ3yusTHdpxKRN//LxbdN0hKAZAzYawFuAKkT7/PDNFTzcUT/Tv90u3ZZ1H3F2t
	cI0e5e598/Y7fyOvdQ08ue5Se5I8TefyOztlrkGHKZcyqojzQJ6XoN2E2fht0enjQoq1/23KNk+
	tl3uw1y7HDPwLrur/BAiwt1OzD90sBLLp6t/e5LT8HD09muarGSFCXpdnzAu/r4q8DRBGYyvPuE
	Uenmkup5w8wUv9nuYYDHLaPsdbhsIugUESM6KCiRKYxFB0RIbJI+iLd73mqzvnMafDJn09H6Im0
	opRFE89swZVXJiLIcumUSdRoAPqndRsJISkc6mgoxZVdpnmTAstxOxcV2DOYC1NPgoY031G04bo
	aULpaasXMIcwRt8ZdZGfcPptV3byKKUMh0b0bSQzgTk2MeWcagACYc2gtUPS5ZqaLiEWzw4bJDA
	xjErnUf/BVae6fGm+e2RSVNnc7jHcpiJ3Qw84o/4rNEkSQzpftvZYf+DeC4YFrQcITjD/YwpM2u
	ko4t5+t2FJFE6D4Hp4=
X-Received: by 2002:a05:6102:5106:b0:7d0:3ed0:c61d with SMTP id ada2fe7eead31-7db48adecd4mr368108137.2.1796763754019;
        Tue, 08 Dec 2026 13:02:34 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db481730a1sm259512137.2.2026.12.08.13.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:02:33 -0800 (PST)
Date: Tue, 08 Dec 2026 16:02:31 -0500
Message-ID: <16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2] proc: consoles: Stop repeating the last console when the
 list changes between reads
To: pmladek@suse.com,
    john.ogness@linutronix.de
Cc: rostedt@goodmis.org,
    senozhatsky@chromium.org,
    printk@lists.linux.dev,
    leitao@debian.org,
    andriy.shevchenko@intel.com,
    gregkh@linuxfoundation.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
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
right behind it. So if each console gets a new, higher list_id when it
is registered or moved from the head to behind it, the consoles behind
the head are always in decreasing list_id order. A reader then only has
to remember the list_id below which consoles are still to be shown, and
which console it showed as the head.

Consoles registered while a reader is partway through the list are
completely ignored. Once it has reached the end, further reads return
nothing until it reads from the start again.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v2: Don't use show() only (Andy)

 fs/proc/consoles.c      | 58 +++++++++++++++++++++++++++++++++++------
 include/linux/console.h |  2 ++
 kernel/printk/printk.c  | 11 ++++++++
 3 files changed, 63 insertions(+), 8 deletions(-)

diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
index b7cab1ad990d..278edbd900bb 100644
--- a/fs/proc/consoles.c
+++ b/fs/proc/consoles.c
@@ -68,11 +68,36 @@ static int show_console_dev(struct seq_file *m, void *v)
 	return 0;
 }
 
+/*
+ * Consoles behind the head are in decreasing list_id order, so those below
+ * @bound are the ones still to be shown. Another console can take the
+ * head's place between reads, hence @head_id (0 means none yet).
+ */
+struct consoles_iter {
+	u64 bound;
+	u64 head_id;
+};
+
+static struct console *c_pending(struct consoles_iter *iter,
+				 struct console *con)
+{
+	hlist_for_each_entry_from(con, node)
+		if (con->list_id < iter->bound)
+			return con;
+
+	return NULL;
+}
+
+static struct console *c_after(struct console *con)
+{
+	return hlist_entry_safe(con->node.next, struct console, node);
+}
+
 static void *c_start(struct seq_file *m, loff_t *pos)
 	__acquires(&console_mutex)
 {
-	struct console *con;
-	loff_t off = 0;
+	struct consoles_iter *iter = m->private;
+	struct console *head;
 
 	/*
 	 * Hold the console_list_lock to guarantee safe traversal of the
@@ -80,19 +105,35 @@ static void *c_start(struct seq_file *m, loff_t *pos)
 	 * place to store the SRCU cookie.
 	 */
 	console_list_lock();
-	for_each_console(con)
-		if (off++ == *pos)
-			break;
 
-	return con;
+	if (!*pos) {
+		iter->bound = U64_MAX;
+		iter->head_id = 0;
+	}
+
+	head = hlist_entry_safe(console_list.first, struct console, node);
+	if (!head)
+		return NULL;
+
+	if (head->list_id != iter->head_id && head->list_id < iter->bound)
+		return head;
+
+	return c_pending(iter, c_after(head));
 }
 
 static void *c_next(struct seq_file *m, void *v, loff_t *pos)
 {
+	struct consoles_iter *iter = m->private;
 	struct console *con = v;
+	struct console *next;
 
 	++*pos;
-	return hlist_entry_safe(con->node.next, struct console, node);
+	if (&con->node == console_list.first)
+		iter->head_id = con->list_id;
+
+	next = c_pending(iter, c_after(con));
+	iter->bound = next ? next->list_id + 1 : 0;
+	return next;
 }
 
 static void c_stop(struct seq_file *m, void *v)
@@ -110,7 +151,8 @@ static const struct seq_operations consoles_op = {
 
 static int __init proc_consoles_init(void)
 {
-	proc_create_seq("consoles", 0, NULL, &consoles_op);
+	proc_create_seq_private("consoles", 0, NULL, &consoles_op,
+				sizeof(struct consoles_iter), NULL);
 	return 0;
 }
 fs_initcall(proc_consoles_init);
diff --git a/include/linux/console.h b/include/linux/console.h
index df23148987ee..b02f4d2422d2 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -325,6 +325,7 @@ struct nbcon_write_context {
  * @dropped:		Number of unreported dropped ringbuffer records
  * @data:		Driver private data
  * @node:		hlist node for the console list
+ * @list_id:		Orders the consoles behind the head of the console list
  *
  * @nbcon_state:	State for nbcon consoles
  * @nbcon_seq:		Sequence number of the next record for nbcon to print
@@ -353,6 +354,7 @@ struct console {
 	unsigned long		dropped;
 	void			*data;
 	struct hlist_node	node;
+	u64			list_id;
 
 	/* nbcon console specific members */
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..2d5a6c8b14b4 100644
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
@@ -4041,6 +4043,12 @@ static u64 get_init_console_seq(struct console *newcon, bool bootcon_registered)
 #define console_first()				\
 	hlist_entry(console_list.first, struct console, node)
 
+static void console_new_list_id(struct console *con)
+{
+	lockdep_assert_console_list_lock_held();
+	con->list_id = ++console_list_id;
+}
+
 static int unregister_console_locked(struct console *console);
 
 /*
@@ -4185,6 +4193,7 @@ void register_console(struct console *newcon)
 	 * Put this console in the list - keep the
 	 * preferred driver at the head of the list.
 	 */
+	console_new_list_id(newcon);
 	if (hlist_empty(&console_list)) {
 		/* Ensure CON_CONSDEV is always set for the head. */
 		newcon->flags |= CON_CONSDEV;
@@ -4193,6 +4202,7 @@ void register_console(struct console *newcon)
 	} else if (newcon->flags & CON_CONSDEV) {
 		/* Only the new head can have CON_CONSDEV set. */
 		console_srcu_write_flags(console_first(), console_first()->flags & ~CON_CONSDEV);
+		console_new_list_id(console_first());
 		hlist_add_head_rcu(&newcon->node, &console_list);
 
 	} else {
@@ -4399,6 +4409,7 @@ void console_force_preferred_locked(struct console *con)
 
 	/* Only the new head can have CON_CONSDEV set. */
 	console_srcu_write_flags(cur_pref_con, cur_pref_con->flags & ~CON_CONSDEV);
+	console_new_list_id(cur_pref_con);
 	hlist_add_head_rcu(&con->node, &console_list);
 }
 EXPORT_SYMBOL(console_force_preferred_locked);

base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

