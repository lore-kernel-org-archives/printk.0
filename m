Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618860;
	b=UuWN/wQ0FiCnjucGNQfJ9l+nqnEvAUWeJVl04sZOBcPbyIjW4LS14jq9SMZhDi9UBe0g
	 FfrzC9aISqx9B5uqnkOqqPOIHUJvs5qyYzjRRVJmPJJkWkDCcM6voW8uTXhxb6MKAlwnh
	 aDTLx34EzFzS+kgzDX/MR/HtAsj2F0xu9cWKgywUlYhEIHQ1wPCt8AxnwF18OQnpGaW8q
	 nLh0jiykFyJW2xl3jDa/RHSk6DIVjwGg94Kj/9HFV5hXNgodk4wZg07xPPHVLKMZlgjuk
	 F0VOwhPx+VgrY4B2BlQDgXVC2ZSKPdaLZkak7OoegBR1ceu14ucqaDjx4qJXduBvnhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pvhN+KLwZf7tr8wjlccrjRGgNfT8UheyckCUL70oiPo=;
	b=Hj8MJy2cJ598RYYw1g7RRP2kf4JUDzvIT048p4y43bnJ4QR8jPFvUjJ9+Lkf6DKXeENq
	 aWeu6l5ktQM+sFnPUGALyLTD2N4ayzIsApt0xD5+TRN+Vx9pDZu9kf7El0gBbES8vBNR7
	 yyaTu0iRPi07SoHiw7IRM7Xa68MO/sJIaIb0aOnw2MrYvyi9eSgnJxaqKKvqRMHXvZcki
	 GtGk1uC8bPxT1Q3j7ME8hTCitVT+FfS4AtbL3GlwWIc74IBRRta8P4Np89OhjUHN7Mf/p
	 1/PSfLG0VNx0bDOUgwntqJjtJkGMZ+VXnbK9anWDeFm1/Kx+bOeY2KT5K7p4S8U7xkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDBFYIgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36B0606A31D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDBFYIgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34971F00936;
	Mon,  7 Dec 2026 04:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618860;
	bh=pvhN+KLwZf7tr8wjlccrjRGgNfT8UheyckCUL70oiPo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NDBFYIgxmNm/7DNT9hycSQlxobCHGsbNLqv+AgyRkzcOZ0l8tqY5ve0cWq9dwW5uo
	 9MP3msRFvPJhL/5yJQFCroUZJw+mMe79Oo2rTxvkuG6JHNxCCaCt8VNFcDNoX+yp/g
	 M3OccUqweyY3edzG+fncoiwXs3SLBAfkhjtily9ifRp/1A7E88RvjuG7YXmqQfkpRH
	 aWR+qg1E5+j/Uh1tl9ShaQ4jm9i3wYutzOqgIYKJAlbxsMHS3XvcboI3cNB0mDN9oc
	 sMln6BQeoxQG2JsZ+4bR7a+ydlEsEmTvlQHkUeajoctApQ+E0Y+oCYVNnaGO8ZtWSE
	 r1djlYWKV7W6A==
Message-ID: <sashiko-outbox-253289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/18] printk: Don't filter sysrq output below the
 global loglevel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:47:39 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tty: sysrq: deferred workqueue handlers miss
  LOG_IGNORE_PER_CON tagging
- [Low] printk: printk_delay() ignores is_printk_ignore_con_level()
  override
--

commit 33bfa64ec23fcfdac6574e40473a78c06e33f88e
Author: Chris Down <chris@chrisdown.name>

printk: Don't filter sysrq output below the global loglevel

This commit adds a LOG_IGNORE_PER_CON record flag and tags records stored
during __handle_sysrq() so consoles use at least console_loglevel as their
effective loglevel when printing them.

> diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
> index c2e4b31b699aa..2632617bc3af0 100644
> --- a/drivers/tty/sysrq.c
> +++ b/drivers/tty/sysrq.c

[ ... ]

> @@ -596,7 +597,11 @@ void __handle_sysrq(u8 key, bool check_mask)
>  	 * provide the user with positive feedback.  We do not simply emit this
>  	 * at KERN_EMERG as that would change message routing in the consumers
>  	 * of /proc/kmsg.
> +	 *
> +	 * The records stored while the handler runs are also tagged, so that a
> +	 * per-console loglevel can't filter them below console_loglevel.
>  	 */
> +	printk_ignore_con_level_enter();
>  	printk_force_console_enter();
> =20
>  	op_p =3D __sysrq_get_key_op(key);
> @@ -634,6 +639,7 @@ void __handle_sysrq(u8 key, bool check_mask)
>  	rcu_read_unlock();
>  	rcu_sysrq_end();
> =20
> +	printk_ignore_con_level_exit();
>  	suppress_printk =3D orig_suppress_printk;
>  }

[Severity: Medium]
Do deferred sysrq workqueue handlers miss LOG_IGNORE_PER_CON tagging?

__handle_sysrq() calls printk_ignore_con_level_exit() as soon as
op_p->handler() returns.  When sysrq_handle_showallcpus() falls back to
schedule_work(&sysrq_showallcpus), sysrq_showregs_othercpus() ->
showacpu() runs after ignore_con_level has returned to 0.

As a result, the local CPU backtrace is tagged while remote CPU
backtraces are stored without LOG_IGNORE_PER_CON and dropped on consoles
with a per-console loglevel quieter than console_loglevel.

[ ... ]

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 0fd263eeb860b..8437b8b1dbaeb 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c

[ ... ]

> @@ -3217,6 +3223,13 @@ bool printk_get_next_message(struct printk_message=
 *pmsg, u64 seq,
>  	force_con =3D r.info->flags & LOG_FORCE_CON;
>  	pmsg_load_execution_ctx(pmsg, r.info);
> =20
> +	/*
> +	 * Records stored while a sysrq handler runs are not filtered out by a
> +	 * per-console loglevel below console_loglevel.
> +	 */
> +	if (r.info->flags & LOG_IGNORE_PER_CON)
> +		con_eff_level =3D max(con_eff_level, console_loglevel);
> +
>  	/*
>  	 * Skip records that are not forced to be printed on consoles and that
>  	 * have a level at or above the caller's effective loglevel.

[Severity: Low]
Should printk_delay() and suppress_message_printing_everywhere() also
account for is_printk_ignore_con_level()?

printk_delay() returns early when !is_printk_force_console() and
suppress_message_printing_everywhere(level) is true, without applying
the console_loglevel floor used here.

When every console has a quieter per-console loglevel and a caller
passes an explicit level (such as __dev_printk() -> dev_printk_emit())
during a sysrq handler, configured printk delays are skipped even though
the record is printed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D10
