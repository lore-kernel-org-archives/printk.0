Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799352;
	b=Y85gJTxY85+vsTZNTbLmUXT5Op3Be/sZISRspAMSHvjz4N6ZEd+b0e+kEWHpL+N4lx8r
	 yGOQc64QOWSzmMuBGbzGl8UfD2CSfsUUOZsHuYRiKSLxw5OjWSJsUrzCIqQWXf9EP0zF9
	 5s6Qoxbh1nUvOFO71+hiy0Q/59xaRgKk6L+RrzwcED6/h+MY2XqV18QNcmtxtDUA0FETM
	 ZOrQPYIlgRtcK66HiyLKH0iYP+c3xd1eC1wRSc2nPF0wlGU4372PB2W8gv8ezNdqNXktf
	 D9Sexig0ymnMD3Y1lcEUCIgzpdONSqwaFMbaB1iybd+a1DbRs2fwpGsyx0SATlnc20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a7I1eiNjm9iNp5OlxNzs8Bkij7inXLwnxXpkHh0ZQIU=;
	b=nSNcuIzypJwJcWQrGlm/OUID5jhlyHCxbwKmI5Ji8qB9ShpB78sEHeKPz/aHigzDxACQ
	 iWw/FXVnsCNmmODePYU02+nEe3DZ5aGlbzxmML+6Qd2PWSqfif1F+YJiSkTV91f3UDMbZ
	 5F3v0/xbylYfd27Im3TafxZJqRPz4D5gq7yuTTFZ7p6ncGo6puYct2s4lDCyHxUr3f9BH
	 2LJWzSJ/0Dq87LCTli4ptbfXelL8renOo04aHs2AtOt/c9d5WR/bVpqpY19Kb01MCCHY9
	 gS/SlLUnG+poFqQt+5fVH4UFMrSBEGRAG5KGEwQl+RLskmPYj/0jQoB/zx7nQ+RBjnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKLnSCrm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3231606A31A
	for <printk@lists.linux.dev>; Sun, 20 Dec 2026 20:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKLnSCrm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09B081F000D9;
	Sun, 20 Dec 2026 20:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797799351;
	bh=a7I1eiNjm9iNp5OlxNzs8Bkij7inXLwnxXpkHh0ZQIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FKLnSCrmZy2c9csXgKbTjS+3BPzUQg//nvSnmy8Gl57oBnAxwNY+74b5hlUJhxcTg
	 QchNIBD3VDetD3Ho1A5debsVfKJ/5JXQge7Poo88XIcylHF/S/R4MEUxlrTZiBOx8i
	 4bRk11aLlpYnxKllZXmMeUVwymdt0mOXLtr4qCxaW2m+5xrX+pCSecwnh8TR0bs3V9
	 J/z/CNbzvUsRAUTEmT3BeMfqnOA3yLN1Ew1Y3LD1BETJJbpuZzW0Ve3kYJ4l03q5OR
	 qVjsOOSFijwhD4pFeraYBeQlGnzO7AUlH2AuCqseA1J7qiGAjJy09XbgWUAZ8h4h1O
	 8B0Ty0SwGqJBA==
Message-ID: <sashiko-outbox-280666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] proc: consoles: Stop repeating the last console when
 the list changes between reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, pmladek@suse.com, john.ogness@linutronix.de
Cc: rostedt@goodmis.org, senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org, andriy.shevchenko@intel.com, gregkh@linuxfoundation.org, kernel-team@meta.com
In-Reply-To: <d4e2883c66228a2b4e0320d4b9c82501a4b730af.1797798034.git.chris@chrisdown.name>
References: <d4e2883c66228a2b4e0320d4b9c82501a4b730af.1797798034.git.chris@chrisdown.name>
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
Date: Sun, 20 Dec 2026 20:42:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] proc: O(N^2) console_list scan in c_find() and c_next() on
  inverted list_id
--

commit 285c35bc2da51be44df8023bf0594c268a14d0b4
Author: Chris Down <chris@chrisdown.name>

proc: consoles: Stop repeating the last console when the list changes betwe=
en reads

This commit assigns each console a monotonic list_id when it first goes beh=
ind
the head of console_list and tracks the iteration state in seq_file private
data so /proc/consoles does not repeat entries when the list changes between
reads.

> diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
> index b7cab1ad990da..ca36b1372020c 100644
> --- a/fs/proc/consoles.c
> +++ b/fs/proc/consoles.c
> @@ -68,11 +68,46 @@ static int show_console_dev(struct seq_file *m, void =
*v)

[ ... ]

> +static struct console *c_find(struct consoles_iter *iter)
> +{
> +	struct console *con, *next =3D NULL;
> +	u64 last =3D U64_MAX;
> +
> +	iter->in_order =3D true;
> +	for_each_console(con) {
> +		if (!c_pending(iter, con))
> +			continue;
> +		if (con->list_id > last)
> +			iter->in_order =3D false;
> +		last =3D con->list_id;
> +		if (!next || con->list_id > next->list_id)
> +			next =3D con;
> +	}
> +
> +	return next;
> +}

[ ... ]

>  static void *c_next(struct seq_file *m, void *v, loff_t *pos)
>  {
> +	struct consoles_iter *iter =3D m->private;
>  	struct console *con =3D v;
> +	struct console *next =3D con;
> +
> +	if (*pos)
> +		iter->bound =3D con->list_id;
> +	else
> +		iter->head_id =3D con->list_id;
> +
> +	if (*pos && iter->in_order) {
> +		hlist_for_each_entry_continue(next, node)
> +			if (c_pending(iter, next))
> +				break;
> +	} else {
> +		next =3D c_find(iter);
> +	}
> =20
>  	++*pos;
> -	return hlist_entry_safe(con->node.next, struct console, node);
> +	iter->bound =3D next ? next->list_id + 1 : 0;
> +	return next;
>  }

[Severity: Low]
Can a single out-of-order console defeat the iter->in_order fast path and
degrade /proc/consoles traversal to O(N^2) under console_list_lock()?

Because console_set_list_id() keeps an existing non-zero list_id,
unregister_console_locked() can promote a console B(1) to head; newer conso=
les
C_1..C_N then register behind it with list_ids 2..N+1, and a later CON_CONS=
DEV
head D(0) leaves [D(0), B(1), C_N(N+1), ..., C_1(2)].

B(1) stays pending until iter->bound drops to 2, so every c_find() sees
C_k->list_id > B->list_id and clears iter->in_order, forcing c_next() to
rescan console_list each step.  With many netconsole targets, lseek() or
pread() via traverse() runs O(N^2) scans in one console_list_lock() hold.

Separately, when *pos is 0, c_next() always falls back to a full c_find() s=
can
even when console_list is already in descending list_id order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/d4e2883c66228a2b4e0=
320d4b9c82501a4b730af.1797798034.git.chris@chrisdown.name?part=3D1
