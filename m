Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403463;
	b=PxHJjcUedqEAZG5bX2B2ssz1rlFjIm3Nu19gT8mMolheOsej+7CA5ptp9hI139vVKJ6z
	 blL5BQ1Wuz4zeULafhetw7923kGZJZd9OyKKuvsmWcefCfkwk/Z13zNDWJKHmV27RaUBZ
	 MOBQMpQmc4FZ6xZ9dAELWvAOWGDZIcxRaJ8AgTXB4nY1NM2fFzB74od88GH3J6j0LXoji
	 rRVAKHTXW4C8LFr8PEbHZPK8ZQ/2NNrxARR1CnTSVK0tpheK98LLobq6HiWYc/PpxMj2p
	 7rgZzifgF0cgPHwA7cQkPObOkaP+M4EOHSip/s8WI8H+VzOskMEbJXREX8E7/GT+pHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ymuK+hNO5jXKXAuYrXT31ufHatVWfws0JC4IoyxJKRA=;
	b=CC7alvbtDG2g3aRWWu01sE0YJFR1t67QHSaw1XuzoigsKLCtGY0l5wNWFiLYZk3++Ztd
	 9Ce+8wpYU7KHzcU6zd4Tx0Sb/QR/xR9HxfEzcmRapSiE82/2HiKOVfIB/o2qYzQpKoYD/
	 X8axrE4jsttABwcIoFOtl9TMudCNzEENkxT+Ygv5/87ERznhGLuZgROgjYQbvd4MndE7a
	 x77PkGKSsIuHauiyhXK7NPkWGUyqhs4PdxkVVZu05UI+vRggy9LNP41v2HRj1cnU9Ovye
	 GCXfGL3PJUF4NhoshFPTIPDZ7sxNm39xv1zk5dcl925i/SvFdbyGzkaFUJOxB0ORyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJl05A5R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F56B606A31A
	for <printk@lists.linux.dev>; Sun, 27 Dec 2026 20:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJl05A5R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175421F000D9;
	Sun, 27 Dec 2026 20:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798403462;
	bh=ymuK+hNO5jXKXAuYrXT31ufHatVWfws0JC4IoyxJKRA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AJl05A5RfNLGccQybwz1nMLUNdmPPZHIhfGA8DTdSw/Bawa4DShecnk1BJ4yNoRi+
	 8CUZIRh+7a1PHTMHrS1N9PEFfmcm+XTKm6w5o0U3rtqzyHvPIjrdrXYTWtWh5b9PMn
	 yfTyucyycJl2MdSigs+kScJWCqhUY/2o29rhwBmZZQpAAAaNVVfYy47Ku4p5MHcyk5
	 S4UGJgR9HP4A4sQqnvg5DHb4DPed7L2afwhoXUTAxN8EhB2FlRWojjj7PdIREMArb1
	 h8hd0GTSb5ep96mIdUzCekvImyzd4rFl1qFt/T+9KzgRbc8x/0LBiP+xNALcA1obWX
	 I9+XHMvbmeUKQ==
Message-ID: <sashiko-outbox-289790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] dyndbg: bypass %pV in __dynamic_pr_debug() fast
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>, "Jason Baron" <jbaron@akamai.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Nathan Chancellor" <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>
Cc: "Petr Mladek" <pmladek@suse.com>, "John Ogness" <john.ogness@linutronix.de>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Jason
 Wessel" <jason.wessel@windriver.com>, "Daniel Thompson" <danielt@kernel.org>, "Douglas
 Anderson" <dianders@chromium.org>, printk@lists.linux.dev
In-Reply-To: <20261227-dd-rc0-v2-3-6bb93d685fe7@gmail.com>
References: <20261227-dd-rc0-v2-0-6bb93d685fe7@gmail.com>
 <20261227-dd-rc0-v2-3-6bb93d685fe7@gmail.com>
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
Date: Sun, 27 Dec 2026 20:31:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dyndbg: dyndbg_kdb_trapping() accesses KDB globals and
  duplicates vprintk()
--

commit bf378dece930ad4b050587362ca605b4abe7dce7
Author: Jim Cromie <jim.cromie@gmail.com>

dyndbg: bypass %pV in __dynamic_pr_debug() fast path

This commit replaces the printk(KERN_DEBUG "%pV", &vaf) call in the
unprefixed __dynamic_pr_debug() fast path with a direct vprintk_emit()
call, guarded by a new dyndbg_kdb_trapping() check to preserve kdb
printk trapping.

> diff --git a/lib/dynamic_debug.c b/lib/dynamic_debug.c
> index fab25b9ce7be9..549814a6fef55 100644
> --- a/lib/dynamic_debug.c
> +++ b/lib/dynamic_debug.c

[ ... ]

> @@ -918,23 +919,30 @@ static noinline void __dynamic_pr_debug_prefix(stru=
ct _ddebug *descriptor,
>  	       __dynamic_emit_prefix(descriptor, buf), &vaf);
>  }
> =20
> +static inline bool dyndbg_kdb_trapping(void)
> +{
> +#ifdef CONFIG_KGDB_KDB
> +	/* Keep kdb printk trapping intact via printk() -> vprintk(). */
> +	return unlikely(kdb_trap_printk && kdb_printf_cpu < 0);
> +#else
> +	return false;
> +#endif
> +}

[Severity: Low]
Should dyndbg_kdb_trapping() read kdb_trap_printk and kdb_printf_cpu
directly and duplicate the check from vprintk()?

Nothing outside kdb and vprintk() accesses these globals directly;
external callers use helpers in include/linux/kdb.h such as
kdb_printf_on_this_cpu().

Duplicating vprintk()'s predicate couples dynamic_debug to kdb internals
and means future changes to kdb trapping or vprintk() dispatch will
silently drift from the unprefixed __dynamic_pr_debug() fast path.

Moving the predicate into a shared helper in include/linux/kdb.h, or
providing a printk helper with an explicit loglevel that preserves
vprintk() dispatch, would keep the check in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-dd-rc0-v2-=
0-6bb93d685fe7@gmail.com?part=3D3
