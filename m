Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618758;
	b=zpvaLkPrjQR1tCIiDYrJ9b8LZAczuwF2mWdNObgL7/9yK0rz8YcDozCKRkZzIxyn6U4G
	 lXcX14FCWWADA7nhDA2uE1tVQ5/JtlADqyTdxTi7t2pFOaTBcAJ/3zszkmPLtxju2KWCl
	 WL1C6unmqw9fdPWJafAxBvDjRkm7sActl5/CPycq0l8Ahi7Gjlh7U4y5OAS05MuoHaq3J
	 dI7zqaUmHFlbTfOrNw5V+qVQjX4kVvEqNd3evQ7yJIq6kWPSA37hlqXj4VGnSZZYzmZBG
	 wy9koO3J5NV2bJ7D5Eh7+AhltkCO8kmuZED/MVonP8fmB4p9c/8osqpej+FeGNS+ooQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QesfPJfbMIr8WbjGr0kyjAVRUpEPvsnA71m6qCOLjcI=;
	b=l2ZJ0iXlsw/oruxV12Onp3Hs/DT+vRKJV7Zax11R5516ewKwH1MUTW+GcHOPj7WN8vBJ
	 mkcK+LRs4Cx1eYQ5qRiCSJZ/Bsr+15lS7JNuojAelTnOE9RStvh0l2x/gsrvapefWE/j8
	 79Yocv4yiQWyj71bfJlWx/hG7yM/UU5KK70G3vLpevWvD0XHpubjFNxZfO708Cv8OtQR3
	 yVONeF7NKbWlPMK+aaOJIjkkEdknhf6lc2aqNb/TOJAOBtwqEg7u+pV2uPZEkbOfIxjAw
	 HZb7DNLGORC3vXt88XSNpDmdmhLbVJAcXObq2xcMheEySlx0r87nP33r5ny70myl7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jULgraZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F4C606A31F
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jULgraZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1A51F0093B;
	Mon,  7 Dec 2026 04:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618758;
	bh=QesfPJfbMIr8WbjGr0kyjAVRUpEPvsnA71m6qCOLjcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jULgraZoFvY374ERHcHxma0K1JVG3V+qJ7ZrrKJYcb+7nyyKl1heDk8n4RkKRmdGD
	 csB5yAEIH+ErBTgcb1NBSak1YHM7ArrV0Zpvlprrfb3yboL5/7gJ6Q8uoEoX3V+QVl
	 kjxk2UXOvR7E2tqAl8pQ0l+db5ZytrF8n82QkUyGVgIFOv/dIwOMy+9+9YjdQwxA6E
	 MJ3tMaKfT9y1p3nI4HJ3oTxGeK9Ls3ESlYpCg7rC4cZgiILbo5y35NOxdq6EU/d9Yn
	 z3ayrtURdplUWdgqYPPZv2VPpAlus6jUyjcoghKrAGOqf5k7gog9t1a/SW7V/KeGlT
	 /2VEHXZcVwP3g==
Message-ID: <sashiko-outbox-253285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/18] printk: Prioritise user-specified
 configuration over platform defaults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:45:57 +0000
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
- [Medium] printk: __add_preferred_console() overwrites options across
  braille entries
--

commit 2e62f60e21e350a4e5957f6054b2fee103aa33ca
Author: Chris Down <chris@chrisdown.name>

printk: Prioritise user-specified configuration over platform defaults

This commit updates __add_preferred_console() so that a later
user-specified console=3D entry on the kernel command line replaces the
stored options of an already-registered console slot.

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 05f8ffe119754..06f20858ffab4 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -2593,6 +2593,19 @@ static int __add_preferred_console(const char *nam=
e, const short idx,
>  		    (devname && strcmp(c->devname, devname) =3D=3D 0)) {
>  			if (!brl_options)
>  				preferred_console =3D i;
> +
> +			/*
> +			 * Only the command line is allowed to override the
> +			 * options of a console which was already added, so
> +			 * that a default added later can't undo what the
> +			 * user asked for.
> +			 */
> +			if (!user_specified)
> +				return 0;
> +
> +			if (options)
> +				c->options =3D options;
> +
>  			set_user_specified(c, user_specified);
>  			return 0;
>  		}

[Severity: Medium]
Can this overwrite c->options when a braille console entry matches an
already-added console?

With CONFIG_A11Y_BRAILLE_CONSOLE enabled, _braille_console_setup() sets
brl_options for console=3Dbrl,ttyS0,57600o8 while leaving "57600o8" in
options.  console_setup() then passes both with user_specified =3D true to
__add_preferred_console().

If ttyS0 is already registered (by platform code or an earlier
console=3DttyS0,115200), c->brl_options remains NULL, yet c->options is
still replaced with the braille entry's serial settings.  That breaks the
baud and framing of the regular serial console.

Should the c->options update be skipped when brl_options or c->brl_options
is set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D3
