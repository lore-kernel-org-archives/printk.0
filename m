Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764608;
	b=o3wzBncccu/0/iJdRKLJISm346zDEcXQsGKuuYr0YvlwUkwbSr2VMk9p3AnRpRYC7lDI
	 FthN92sidLRBoRON+lzEy5hR54UnMSsbAV6TKQ5CfuLiUStB0tkhV818LX7MtjuuSs4S9
	 FBwE00x18gli0903zbTh48mnAezkn+PnZT6aiFM6sXvh4ikn87F8TkEOyliBaYh3g2ing
	 hT+syBV8CKY1bacarDwbRdb/Kzq82lkPZ2btgolCX+Vth1zFFmCxnbYvWVHK10CMFtWpb
	 TjjE+tw2fCGqe9FT37qj56dF84SJs64V5yxbHNa33FSLTGuJ30SkrV8KR7ZI2SwRnXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8ucurcTBklaOlWrUvuOsweG61B8YCxQMCbkhQM4PTVA=;
	b=JXLQWCjpkVMgvVyAnynEV8N1Yk/4+c2KxfUhkQpT3IxGffsluI6VOkr8la823la/WiC9
	 VmJFiZuNcFmugez0SbyJdDR0wxFYvyEDP2Q1jfbp32dsSNlYxrpotayXT5M/YEz8NJbkZ
	 G5g+bQmjhztwwLiRuvuNn39ZJobnqnf/Hu7pVcX3kur64ie2hvSyoeTrwv0vgFCOBLCBe
	 Bi0TvEq5TOZotevlloqo0OiSm7UwRn1Vk7ZdKOCgUbXcP09HOez7Laes3DkR4G/Onb0Bw
	 LIGwGZfvMQND8hiskUrIxqBlElXvDm4xSiS+G5cuq4+rizVaH+2rTaVnWgpS3SKmcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdJjGJzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53206606A330
	for <printk@lists.linux.dev>; Tue,  8 Dec 2026 21:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdJjGJzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95FAE1F0092B;
	Tue,  8 Dec 2026 21:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764608;
	bh=8ucurcTBklaOlWrUvuOsweG61B8YCxQMCbkhQM4PTVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LdJjGJzsyhxKbIwKpQ/BoyNSHvWfYitUwYCcS3LptD1QgBarLdXJYaSsDkPUAdHs0
	 gqiVrc1ObyX20QWo2ZlcHYK338EXUqjGvRhomfmQwjOlixvfAQEvClI7oJWOO7qGSP
	 c8EpN87I4gX0G0hnjTn9mFrWI5InUMKnqehw5IS8YAsRf1aFM6JIqlJe/3phvbWfvS
	 XxGNDmbaR0GtA8MUdyM0Q3APdl818RFArYk+yo191uCFM4Sfb+g2lAvDsB80abcszC
	 5WgPL3UvpL7Ue7uIawKIv+G4B+iUepan8JANMGvQFJi64Zpup0iu29H4WK7DnEFztz
	 pxY6YV/6aV8iQ==
Message-ID: <sashiko-outbox-257490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] proc: consoles: Stop repeating the last console when
 the list changes between reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, pmladek@suse.com, john.ogness@linutronix.de
Cc: rostedt@goodmis.org, senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org, andriy.shevchenko@intel.com, gregkh@linuxfoundation.org, kernel-team@meta.com
In-Reply-To: <16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name>
References: <16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:16:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] proc: consoles: console_new_list_id() on demoted head skips
  unshown console
- [Low] proc: consoles: missing Fixes trailer referencing commit
  23308ba54dcd
--

commit a7c701712f38d4db149d55b85a001e162b633c80
Author: Chris Down <chris@chrisdown.name>

> proc: consoles: Stop repeating the last console when the list changes bet=
ween reads
>
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") in net-next, a console is registered or unregistered every time
> a netconsole target is enabled or disabled through configfs. But this
> can cause inconsistent behaviour like this;
>
>     ttyS0                -W- (EC N  a)    4:64
>     netcons_1churn10     -W- (E  N   )
>     netcons_base0        -W- (E  N   )
>     netcons_base0        -W- (E  N   )
>
> The reason is that when a read() needs more of the list, seq_read_iter()
> calls c_start() with the number of consoles it has shown so far.
> c_start() then counts that many entries from the head of console_list to
> find the next one. However, this only finds the right console if the
> list hasn't changed.
>
> In mainline with one netconsole target enabled this doesn't actually
> even really need a race:
>
>     # cd /sys/kernel/config/netconsole
>     # { cat; echo 1 > t1/enabled; cat; } < /proc/consoles
>     ttyS0                -W- (EC N  a)    4:64
>     netcon0              -W- (E  N   )
>     netcon0              -W- (E  N   )
>
> So instead, let's find the place again by a key rather than by counting.
>
> register_console() puts a new console either at the head of the list or
> right behind it. So if each console gets a new, higher list_id when it
> is registered or moved from the head to behind it, the consoles behind
> the head are always in decreasing list_id order. A reader then only has
> to remember the list_id below which consoles are still to be shown, and
> which console it showed as the head.
>
> Consoles registered while a reader is partway through the list are
> completely ignored. Once it has reached the end, further reads return
> nothing until it reads from the start again.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a bug in /proc/consoles traversal introduced when the file was
added.  Should this include:

  Fixes: 23308ba54dcd ("console: add /proc/consoles")

[ ... ]

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 5dbcf8a9909bb..2d5a6c8b14b4a 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c

[ ... ]

> @@ -4185,6 +4193,7 @@ void register_console(struct console *newcon)
>  	 * Put this console in the list - keep the
>  	 * preferred driver at the head of the list.
>  	 */
> +	console_new_list_id(newcon);
>  	if (hlist_empty(&console_list)) {
>  		/* Ensure CON_CONSDEV is always set for the head. */
>  		newcon->flags |=3D CON_CONSDEV;
> @@ -4193,6 +4202,7 @@ void register_console(struct console *newcon)
>  	} else if (newcon->flags & CON_CONSDEV) {
>  		/* Only the new head can have CON_CONSDEV set. */
>  		console_srcu_write_flags(console_first(), console_first()->flags & ~CO=
N_CONSDEV);
> +		console_new_list_id(console_first());
>  		hlist_add_head_rcu(&newcon->node, &console_list);

[Severity: Medium]
Can reassigning console_first()->list_id here cause an in-progress
/proc/consoles reader to skip a console that remained registered throughout
the read?

If the head unregisters between reads, the next (unshown) console becomes
console_first().  A subsequent preferred console registration then bumps
that unshown console's list_id past the reader's saved iter->bound:

Reader (/proc/consoles)             Console list updates
read #1 on [A(1), B(2)]
  c_start() -> A(1)
  c_next(A) -> bound =3D 3, stops
                                    unregister_console_locked(A)
                                      list is now [B(2)]
                                    register_console(C, CON_CONSDEV)
                                      C->list_id =3D 3, B->list_id =3D 4
                                      list is now [C(3), B(4)]
read #2 (bound =3D 3)
  c_start() skips C(3)
  c_pending() skips B(4)  <-- B omitted

B is silently omitted from /proc/consoles even though it was present before
the file was opened and never unregistered.  console_force_preferred_locked=
()
has the same issue when it calls console_new_list_id(cur_pref_con) on a
demoted head.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/16413db87c8b5e5a8b0=
f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name?part=3D1
