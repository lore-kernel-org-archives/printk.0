Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618539;
	b=fG2YS7GJ5Eoj0h7qSyH3F//9AVYwYhIxPk2zLgUasaYlKXEK7b76StGMXy9T1Wx7zWp1
	 4T8HQgfhFIrIv4VhphHjt1YCv1wxEZoxuzR8hJB3nqb6Aq9ITw2AXKFwx/xNAPoDcCzXZ
	 6I90uphLpHtAEFLcuVYcPfYhoboZ28bDbiooqpYujPMUwwQbIqBt4R4hX02kky4M0NnLB
	 ngpKYGb/J5bsE7eL7UIlt/iHtRsucGQGGnSUAZ/JyJs5ou7+RSIAZ8a1IzdJf3AIkAD8w
	 i6l0Subb7jo7TT78Tbo1N5EmNBfAjNqh7zE97uCRn6ySY52FB3pbkL2RgKnJp0Bbz3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rQ9kYvcPiWd3H97GkSimR3FW0E03Ok5jkxO1gASjdc0=;
	b=pSYdokCGfjgBQCBUqgWlIS1NQt7n0bYY82DszSYbLlD+OAflIo1GRm54R+YM1CvsjDj1
	 vB0BDfnjDKHzNP8isSo8nb++u9JdQ0+IoE1rVDtI322dA1YFzNEQqU6hK8RUbU+1i4A9c
	 9KPccqIjCjZc8lxys4cOTnALzD6+Y9yL8Cmcsk8dttawtb5POHwsBSjDSS/6wxZnT22uD
	 xCDnMADMsd6ObHE7flDYmH0b/nAImINPxmAsANz5AZg+Mvhb0gsQPWIfU3hMD/WbfgG2s
	 SmPh3jHRui3sAgqy8GgMoQRW3IvYL1xrAM+g1gQul374/sPXqLw+5SZUlFmWIiFIx4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MlpnR7O/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF8F60A383B
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlpnR7O/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3C21F0093B;
	Mon,  7 Dec 2026 04:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618539;
	bh=rQ9kYvcPiWd3H97GkSimR3FW0E03Ok5jkxO1gASjdc0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MlpnR7O/4C9ffXrUN9DICErvMoH2MuF33kzOmvkxpa2mPy8dIv45ShukuG+d80K0E
	 i0y7e22OjzjJfp6k53J/SnfTyuNLF2aa0TmW57Utb6Wre73Sg0a228dV6922TFj5JN
	 ZwaDod1R/kcVVI/hvtd8c3IvCRnvx/ZbIXMjhrBQzqFGLn+E81yieSd/gY5reQ00PD
	 ww789EfbbibPEuUtbMXEAROEQ2ePc8ivFNbIOcLAZSF8P6pZ2UQsccdOlWde6j8xUN
	 aoSlelo73OGG4o2tR5+iO8YBLQg0p9MbX8CSPf9ZfgCJEZZ2L8EEvWTBOktbfIYP9V
	 ATrGgGisC0KEw==
Message-ID: <sashiko-outbox-253276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:42:17 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] printk: stale console_loglevel read before prb_read_valid()
  drops messages
--

commit 587a8aec88adad00a3d0c1c4b5898f693a03dff5
Author: Chris Down <chris@chrisdown.name>

printk: Pass the effective loglevel to printk_get_next_message()

This commit replaces the may_suppress boolean parameter of
printk_get_next_message() with an effective console loglevel supplied by
each caller, and updates suppress_message_printing() to check against it.

> diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
> index 5f8afaca88665..a27db513a6203 100644
> --- a/kernel/printk/nbcon.c
> +++ b/kernel/printk/nbcon.c
> @@ -1014,7 +1014,7 @@ static bool nbcon_emit_next_record(struct nbcon_wri=
te_context *wctxt, bool use_a
>  	if (!nbcon_context_enter_unsafe(ctxt))
>  		return false;
> =20
> -	ctxt->backlog =3D printk_get_next_message(&pmsg, ctxt->seq, is_extended=
, true);
> +	ctxt->backlog =3D printk_get_next_message(&pmsg, ctxt->seq, is_extended=
, console_loglevel);
>  	if (!ctxt->backlog)
>  		return nbcon_context_exit_unsafe(ctxt);
> =20
> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 06f20858ffab4..55cbff58cd625 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c

[ ... ]

> @@ -3079,9 +3081,9 @@ bool printk_get_next_message(struct printk_message =
*pmsg, u64 seq,
> =20
>  	/*
>  	 * Skip records that are not forced to be printed on consoles and that
> -	 * has level above the console loglevel.
> +	 * have a level at or above the caller's effective loglevel.
>  	 */
> -	if (!force_con && may_suppress && suppress_message_printing(r.info->lev=
el))
> +	if (!force_con && suppress_message_printing(r.info->level, con_eff_leve=
l))
>  		goto out;
> =20
>  	if (is_extended) {
> @@ -3154,7 +3156,8 @@ static bool console_emit_next_record(struct console=
 *con, bool *handover, int co
> =20
>  	*handover =3D false;
> =20
> -	if (!printk_get_next_message(&pmsg, con->seq, is_extended, true))
> +	if (!printk_get_next_message(&pmsg, con->seq, is_extended,
> +				     console_loglevel))
>  		return false;
> =20
>  	con->dropped +=3D pmsg.dropped;

[Severity: Medium]
Can loading console_loglevel before printk_get_next_message() cause
console_emit_next_record() and nbcon_emit_next_record() to permanently
drop messages logged right after raising console_loglevel?

Previously, printk_get_next_message() called prb_read_valid() before
reading console_loglevel, so desc_read()'s smp_rmb() paired with the
barrier in _prb_commit().  Loading console_loglevel in the callers
breaks that ordering, and console_emit_next_record() is preemptible:

CPU0                              CPU1
                                  console_emit_next_record()
                                    load console_loglevel (4)
console_verbose()
  console_loglevel =3D 15
printk()  /* level 4 */
  _prb_commit()  /* seq N */
                                    printk_get_next_message(..., 4)
                                      prb_read_valid()  /* reads N */
                                      suppress_message_printing(4, 4)
                                        <-- suppresses record N
                                    con->seq =3D N + 1

The same race applies to nbcon_emit_next_record(), which advances
nbcon_seq past the suppressed record.  Diagnostic messages logged
right after console_verbose() during an oops or panic can be skipped
on that console even though they remain in the ringbuffer.

Reading the effective loglevel inside printk_get_next_message() after
prb_read_valid() would preserve the ordering with _prb_commit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D4
