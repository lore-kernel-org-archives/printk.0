Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619300;
	b=z3tDNCzbnFmxZHS8Yd6Kv0O7kruTCK1ERk1/6qTLKVfPtyQu0nZzGlazrGnDiDIzbzIh
	 vM/0F7QIRJuJEY8zGHTrY6yygLJWRuceRyFkr7TcJsMOh7jswjm952T1ok9KGkHp9KDMz
	 PErIL/OnHWh+z24f1HFEU0qU4DF66PZ4vdvMEwMFNMuwHYebIDoTFctId6QovD5mXHB4a
	 wXPfaJKH/w7YdG0HD1SON7I11qtCbfOYaM+hz68ZOc2WzIiXwLpRpfp1pEu6GWRR37wT4
	 QtYqoIh1nWnNIvhnjIO5+E0lMO5q7pISojjYRyJU5W8UrSICJtmiAgF+YYqltXnoKWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=O9yW0GLOJJqkpuTPI+oaTswlPZ+D1mYucey+POv0rcc=;
	b=jQEKdjZIdb/ozkjb3Kc6/qnve3ZO+ln3cuuUKWd8Sl0AskvyKiAnT5dXy+UIbrR7d12c
	 SimrrvZPOd7tT+OCx2w++sSyS3N8Eqgjpr+1QqBxUFrpI3X+7JIdAraOST5hsUXHy/e8G
	 nAd12oXekI8PBSCggEccxh7lIY/WftklhCUOdLp5O2UfJk98aeQdZxncc+exkdd8sYEIk
	 L/oUIZd7PrpEAysncoZEtJqJq1Ptk37RdXaSBsAZhtZdbhjHtKtensS8v0haxlwbeI+mg
	 r5TVgvDM3gwJelz1WZ1QbIsftI2ENzptecZDgfM1Kk55WN1RGuK8zpOnTOxFEJWqMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMjRFKB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42147606A321
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMjRFKB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17201F00A1F;
	Mon,  7 Dec 2026 04:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619300;
	bh=O9yW0GLOJJqkpuTPI+oaTswlPZ+D1mYucey+POv0rcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PMjRFKB6ojConeAd4jrPaC3wKEn48XSlivlEZ/ywgOVp/KJyrWXvCIdYJT2lgX6a/
	 utS8Ku9mIVzFghad7yTlHTGStqfNVxAFqm4nty+itzs5cxELH1s3GK92cjgZj1rf8F
	 fL2rgTz47wUy8wf6SDEx1tT9db2Pd5dM38qvoePWfvlcDJ2yWom1AOu4tpnTbTSr/d
	 k+yWsTaiNmyfZfkr/ZKFDkomrLy9GVTcExIXZ/y+CfOy50xNcziERCYI95lmh1VGnO
	 7yTtHxb8WUjntNzIx2L0XtDAC7iJQVWQujL0PIVtY6V5RVz5Smy8J8M+guyCj2/Apg
	 2k2OTMqJlbCkg==
Message-ID: <sashiko-outbox-253309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 15/18] printk: Deconstruct kernel.printk into
 discrete sysctl controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <553fa6fcb90fbff886bcd1351187d48fdccb8ff7.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <553fa6fcb90fbff886bcd1351187d48fdccb8ff7.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:54:58 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] printk: saved_console_loglevel sentinel collision skips override
  restore
- [Low] printk: console_loglevel raised before restoring
  ignore_per_console_loglevel
- [Low] printk: TOCTOU race on minimum_console_loglevel in
  console_loglevel_u2k_conv()
--

commit ef945206885c9d871f0002a56af014e29657c9e4
Author: Chris Down <chris@chrisdown.name>

printk: Deconstruct kernel.printk into discrete sysctl controls

This commit adds kernel.console_loglevel and
kernel.default_message_loglevel sysctls and extracts
syslog_set_console_loglevel() so that writing kernel.console_loglevel
also clears state saved by SYSLOG_ACTION_CONSOLE_OFF.

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 9c554ad16cca3..e66199a562737 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c

[ ... ]

> +void syslog_set_console_loglevel(int level)
> +{
> +	mutex_lock(&syslog_lock);
> +	console_loglevel =3D level;
> +	/*
> +	 * If SYSLOG_ACTION_CONSOLE_OFF forced ignore_per_console_loglevel,
> +	 * restore the previous setting so per-console loglevels continue
> +	 * to work after administrators re-enable logging this way.
> +	 */
> +	if (saved_console_loglevel !=3D LOGLEVEL_DEFAULT) {
> +		if (saved_ignore_per_console_loglevel_forced)
> +			ignore_per_console_loglevel =3D saved_ignore_per_console_loglevel;

[Severity: Low]
Can setting console_loglevel before restoring ignore_per_console_loglevel
expose a transient state where consoles with a restrictive per-console
loglevel emit messages at the raised global level?

CPU0                                 CPU1
syslog_set_console_loglevel()
  console_loglevel =3D level
                                     console_effective_loglevel_source()
                                       ignore_per_console_loglevel =3D=3D t=
rue
                                       return LLS_GLOBAL
                                     console_effective_loglevel()
                                       return console_loglevel <-- raised
  ignore_per_console_loglevel =3D
    saved_ignore_per_console_loglevel

Both console_effective_loglevel_source() and console_effective_loglevel()
read these variables without syslog_lock, and SYSLOG_ACTION_CONSOLE_ON in
do_syslog() updates them in the same order.  Restoring
ignore_per_console_loglevel before raising console_loglevel avoids
exposing the raised global level while the override is still active.

> +		saved_console_loglevel =3D LOGLEVEL_DEFAULT;
> +		saved_ignore_per_console_loglevel_forced =3D false;
> +	}

[Severity: Low]
Can saved_console_loglevel collide with the LOGLEVEL_DEFAULT (-1) sentinel
and skip restoring ignore_per_console_loglevel?

Global console_loglevel can be set to -1 via /proc/sys/kernel/printk or
loglevel=3D-1 on the kernel command line.  If SYSLOG_ACTION_CONSOLE_OFF runs
with console_loglevel =3D=3D -1, do_syslog() saves -1 into
saved_console_loglevel while still forcing ignore_per_console_loglevel to
true.

A subsequent write to kernel.console_loglevel, SYSLOG_ACTION_CONSOLE_LEVEL,
or SYSLOG_ACTION_CONSOLE_ON then sees saved_console_loglevel =3D=3D
LOGLEVEL_DEFAULT and skips restoring ignore_per_console_loglevel, leaving
all per-console loglevels ignored.  Tracking saved state with an explicit
boolean avoids colliding with LOGLEVEL_DEFAULT.

[ ... ]

> diff --git a/kernel/printk/sysctl.c b/kernel/printk/sysctl.c
> index f15732e93c2e9..7eee3715d75df 100644
> --- a/kernel/printk/sysctl.c
> +++ b/kernel/printk/sysctl.c

[ ... ]

> +	if (minimum_console_loglevel > CONSOLE_LOGLEVEL_MIN &&
> +	    level < minimum_console_loglevel)
> +		level =3D minimum_console_loglevel;
> +
> +	syslog_set_console_loglevel(level);

[Severity: Low]
Can a concurrent write to kernel.printk race with these three plain reads
of minimum_console_loglevel and bypass console_clamp_loglevel()?

CPU0                                 CPU1
console_loglevel_u2k_conv(3)
  minimum_console_loglevel > 1 (5)
  level < minimum_console_loglevel
                                     proc_dointvec() (kernel.printk)
                                       commit_conv_vec()
                                         minimum_console_loglevel =3D 0
  level =3D minimum_console_loglevel   <-- reloads 0
  syslog_set_console_loglevel(0)     <-- bypasses clamp

Because kernel.printk updates console_printk[] locklessly via WRITE_ONCE()
in commit_conv_vec() without validation, reloading minimum_console_loglevel
can pass 0 to syslog_set_console_loglevel(), silencing KERN_EMERG messages,
and is also a data race.

Snapshotting minimum_console_loglevel once into a local variable with
READ_ONCE() avoids both the data race and the reload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D15
