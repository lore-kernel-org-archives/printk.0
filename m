Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221875;
	b=LAbyIJC9QRWo1LFiGZErwcp8hrXkznehiYeBNDp4TUhBzX0EwHB5xznLVnuqvEhtfbAS
	 Okaf8bpJF43xyfVCaNiqGO/+zmfYj6ZFRLiH3fjCKWt6adHcC8yv4PFPwsfvy0q/M8H6h
	 Er4i6qd7HhNyaa4dyT4cdYjJGtaZV4Rj76NgaVYFkXoruiLuRblqm11crQhi8zMc77zjS
	 pCtyuYT/uVnsNt8ocQaGrQ2+YHcKj5lq5nulIKFwvz4sNoXoJCcUUqht/9YJzbpJPtQts
	 sDR/oaOmkYicce4CHSD8JKa+LjQWdkc4EapmOtQ+XksvxABqps26CBW0ry3HgmBPpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oQ8A6sflYEOFgD3+5/gHOtAtkXSGR3cSWETi0Y3myTk=;
	b=i/i1fIaEnSp4Fs0SYNAooL1hY2OE1VcPu+CDyFlXouw5DtLpxQvmDgZdYFGjbzuajwMx
	 vp3yIAb82BLCDUWYP2vqucLjEFZw5V4WqNzAQe1Vi7bXjhXHeIqZappwllxpBswmwi6Rq
	 SbQJGbvpVFuk6LLe000qmbF0nGjbJCPbIhbM93pYQDpzvL9EjAnkzUXxJEoHtYQiaaPrK
	 CyP0359q24bKqqCO+MLc+/mU0xtUo17Fcf8bI01Ewma9W3H264HZTgBx/zOYXUHwRAW74
	 T+4JcmAId8S7TVT/LfHEwklcWxawq32n1B4we46bTkDbQX1K4tHgjECN4XmzMhPo5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0lggo5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DF2606A31D
	for <printk@lists.linux.dev>; Mon, 14 Dec 2026 04:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0lggo5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6271F00936;
	Mon, 14 Dec 2026 04:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221874;
	bh=oQ8A6sflYEOFgD3+5/gHOtAtkXSGR3cSWETi0Y3myTk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g0lggo5DEx31Li4DQVuKPTZx9tWTgm5wBObRreVtFlRToN+aa6th96nMT7vRp18oe
	 LcUapSApepGSqC0TasaAIzazm/igf89e86ep4p6FTN/AVgFhyS5sgDeotHNstsLznI
	 y1MHDSUV/vO2r9ASArSnsLyAHssh+Pca/4oQ5AbAIYKkOFGTdjh48YsS4US18+e5Cq
	 HTqr4TkLthW/ZhOEwgX4b34iowjTY6za7ECTMWCtLW63pxYehZFEQAt6NnsYsyvEX/
	 JX3PznFKyDgay+rc6aLg41OVAwSs0NovO4WfphTtKJMpZiNdEzIb4u4MhHC3DsBKPJ
	 nYHt2gvJwn9vA==
Message-ID: <sashiko-outbox-267784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH printk v5 6/8] console: Support unsafe flushing for
 panic/emergency restarts
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Ogness" <john.ogness@linutronix.de>, "Petr Mladek" <pmladek@suse.com>
Cc: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Breno Leitao" <leitao@debian.org>, printk@lists.linux.dev, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>
In-Reply-To: <20261213041727.551897-7-john.ogness@linutronix.de>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
 <20261213041727.551897-7-john.ogness@linutronix.de>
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
Date: Mon, 14 Dec 2026 04:17:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] printk: nbcon_check_unsafe() omits hostile takeover on panic
  restart
- [Low] printk: nbcon_atomic_flush_unsafe() kernel-doc contradicts
  restart policy
--

commit 54f4d039b98a31f4ebe820c06b8e781529045a69
Author: John Ogness <john.ogness@linutronix.de>

console: Support unsafe flushing for panic/emergency restarts

This commit adds the unsafe_flush_policy field to struct console and the
PR_FLUSH_REASON_RESTART flush reason, and updates nbcon_check_unsafe() to
evaluate per-console panic and emergency restart policies.

[ ... ]

> diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
> index 396fe87b309ef..7eaaeb37a3661 100644
> --- a/kernel/printk/nbcon.c
> +++ b/kernel/printk/nbcon.c

[ ... ]

> @@ -1472,9 +1473,11 @@ enum nbcon_prio nbcon_get_default_prio(void)
>   * In addition, @allow_unsafe_takeover is set to true when it is allowed
>   * to perform unsafe hostile takeovers. Otherwise it is set to false.
>   */
> -static bool nbcon_check_unsafe(enum pr_flush_reason reason, bool *allow_=
unsafe_takeover)
> +static bool nbcon_check_unsafe(struct console *con, enum pr_flush_reason=
 reason,
> +			       bool *allow_unsafe_takeover)
>  {
>  	enum nbcon_prio prio =3D nbcon_get_default_prio();
> +	int uf_policy =3D con->unsafe_flush_policy;
>  	bool ret =3D false;
> =20
>  	*allow_unsafe_takeover =3D false;
> @@ -1483,6 +1486,12 @@ static bool nbcon_check_unsafe(enum pr_flush_reaso=
n reason, bool *allow_unsafe_t
>  	case PR_FLUSH_REASON_RUNTIME:
>  		/* Never unsafe flush during runtime. */
>  		break;
> +	case PR_FLUSH_REASON_RESTART:
> +		if (prio =3D=3D NBCON_PRIO_PANIC)
> +			ret =3D (uf_policy & NBCON_UF_POLICY_PANIC_RESTART);
> +		else if (prio =3D=3D NBCON_PRIO_EMERGENCY)
> +			ret =3D (uf_policy & NBCON_UF_POLICY_EMERGENCY_RESTART);
> +		break;
>  	case PR_FLUSH_REASON_HANG:
>  		/*
>  		 * Always unsafe flush and allow hostile takeover

[Severity: Medium]
Should PR_FLUSH_REASON_RESTART also set *allow_unsafe_takeover when prio
is NBCON_PRIO_PANIC?

In __nbcon_atomic_flush_pending(), allow_unsafe only gates consoles with
CON_NBCON_ATOMIC_UNSAFE via console_is_usable_unsafe().  Hostile takeover
of a console held in an unsafe section depends solely on
allow_unsafe_takeover.

If a panic reboot or kexec interrupts a CPU inside an nbcon unsafe
section, nbcon_context_try_acquire_hostile() returns -EPERM and drops
the panic logs.  That makes NBCON_UF_POLICY_PANIC_RESTART a no-op on
safe nbcon consoles and blocks netconsole if interrupted mid-write.

Setting *allow_unsafe_takeover =3D ret in the NBCON_PRIO_PANIC branch
would allow panic-CPU hostile takeovers while keeping them disabled for
NBCON_PRIO_EMERGENCY.

[ ... ]

> @@ -1698,7 +1707,7 @@ static void __nbcon_atomic_flush_pending(enum pr_fl=
ush_reason reason, u64 stop_s
>  		if (!(flags & CON_NBCON))
>  			continue;
> =20
> -		allow_unsafe =3D nbcon_check_unsafe(reason, &allow_unsafe_takeover);
> +		allow_unsafe =3D nbcon_check_unsafe(con, reason, &allow_unsafe_takeove=
r);
> =20
>  		/*
>  		 * Include consoles with unsafe write_atomic() implementations

[Severity: Low]
Should the kernel-doc for nbcon_atomic_flush_unsafe() be updated to
match the new restart policy?

It still states unconditionally that unsafe hostile takeovers are
allowed and performed if necessary.  With PR_FLUSH_REASON_RESTART,
unsafe usage now depends on the flush reason, priority, and console
policy, and hostile takeovers remain forbidden outside NBCON_PRIO_PANIC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213041727.5518=
97-1-john.ogness@linutronix.de?part=3D6
