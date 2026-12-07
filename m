Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619018;
	b=wfOz8IV+Jj2XWKkZGupCsy1fUmr7JPTWikydzTjL/rXFzU4raDuJrcR1iSgiJOBcIcUf
	 MbjFf3TfOJy/dEePuXLlEwNwm3+/qiQ5lUv5k86Lng2p6apLzrkbS/+y2dmhjFJj+pltw
	 MBnXEjSO1fCNdfI4DAMXImxy+KSn4rxPZyfrjC+UuEuKA9yFCtSKUPniSC/yZWdW7DesZ
	 LylMLFISl53WP6INIyMi6Him27jw3XnvRfLlhWh1qL4vS9c0HDRLS5gDy5UyQkadZU9Pm
	 6VEP/WIPvgBePtaZ3Dv1Ki2wZc6tfU7TA0iABsYURBwVTgoVY9k4UNQG64TZutm3HYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MkYLytL7GV/366gBsWHgBnZaLV8jgnU3JOsI8q+vVjM=;
	b=CsUVGmQAiLoBLrt+X2LrOkz7pAxoFb9iYVTksiqG89hRegnRKi527dO2MjFNUmMjixgU
	 kQzATGjLPKiqv1B1I+a60qz9viMZgkZfCnELIB7NIV66Ib6BCutWsPT3g+yU0k0/s9zXw
	 o6gJlQ08V7QgVEa/wltX5hbquNchUfD3C3ID3U6vPyb2PfO833JhBTZFbeZirsCYdSET9
	 KqF8hJAjpVbIUNjTWX+p95gOp/GLqrXOxddx/femNPYE2ncd0k5u/37GmYK2KqnWaMLiq
	 uPcmtw+xmQvcfbcVNl/R3CCkY9IxAicM6W9NoLJdfEb+P6C4Uqt2NnlekDofEJ5m0vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOMf+SAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246CD606A31D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOMf+SAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C11C1F00936;
	Mon,  7 Dec 2026 04:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619018;
	bh=MkYLytL7GV/366gBsWHgBnZaLV8jgnU3JOsI8q+vVjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cOMf+SAtZuNt6I5nBsrEVYVChagIuJW1D49806ukcHnTUxSGhkedrCkSyVwpwau2a
	 DuS1hosiWwaO5Vl5DCgH/aBoDL18fUzb1hZqPEAFHtH/Q0yEFr6f74ERJXzLZXBlAL
	 KXrqLBGm/+ZY4OF4HNz5I7S3X1aXagrZaFDnu63Y3NY/iZBQ/eEdgMRobYv2VvZxAV
	 1EazujecR9ul0wWtV0ZgoNg0q8EpMivT4q+jiqG0hYrVvrIMvVxaC5188qxt9Tr+Pn
	 L+rqvcgnOL1zK3huEj+uf8M1k6vD+yJh+bJZgqUqQCVVYZA4xHdX4j2YVImBfCeSQZ
	 gTjlXPysZrjPA==
Message-ID: <sashiko-outbox-253297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/18] printk: console: Introduce sysfs interface for
 per-console loglevels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <4fcacd1943ad43804431241c50d816f1596fc8c6.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4fcacd1943ad43804431241c50d816f1596fc8c6.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:50:17 +0000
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
- [Low] docs: netconsole.rst documents nonexistent per-target console
  sysfs paths
- [Low] printk: unmarked read of minimum_console_loglevel in
  loglevel_store()
--

commit 7c624372f401dbc6ea1d08244da09a4da17ec5c5
Author: Chris Down <chris@chrisdown.name>

printk: console: Introduce sysfs interface for per-console loglevels

This commit adds effective_loglevel, effective_loglevel_source, and
loglevel sysfs attributes to each console's /sys/class/console/ device,
normalizes a zero console->level to LOGLEVEL_DEFAULT during
register_console(), and updates the related documentation.

> diff --git a/Documentation/networking/netconsole.rst b/Documentation/netw=
orking/netconsole.rst
> index 694bca4803d50..a9187a718e1c4 100644
> --- a/Documentation/networking/netconsole.rst
> +++ b/Documentation/networking/netconsole.rst
> @@ -75,6 +75,21 @@ Built-in netconsole starts immediately after the TCP s=
tack is
>  initialized and attempts to bring up the supplied dev at the supplied
>  address.
> =20
> +You can also set a loglevel at runtime. Each netconsole target has its
> +own console, and its directory in /sys/class/console/ has the same name
> +as the console in /proc/consoles. For a target called foo which was
> +created through configfs, that is netcons_foo0::
> +
> +  $ ls -l /sys/class/console/netcons_foo0/
> +  total 0
> +  lrwxrwxrwx 1 root root    0 May 18 13:28 subsystem -> ../../../../clas=
s/console/
> +  -r--r--r-- 1 root root 4096 May 18 13:28 effective_loglevel
> +  -r--r--r-- 1 root root 4096 May 18 13:28 effective_loglevel_source
> +  -rw-r--r-- 1 root root 4096 May 18 13:28 loglevel
> +  -rw-r--r-- 1 root root 4096 May 18 13:28 uevent
> +
> +See Documentation/admin-guide/per-console-loglevel.rst for more informat=
ion.

[Severity: Low]
Does each netconsole target actually register its own console and sysfs
directory?

In drivers/net/netconsole.c, netconsole only registers two shared
consoles: netcon0 for basic targets and netcon_ext0 for extended
targets.  There is no per-target netcons_foo0 directory, and setting
loglevel on either affects all targets in that group.

[ ... ]

> diff --git a/kernel/printk/sysfs.c b/kernel/printk/sysfs.c
> index f593b9eee830f..87e1f31f3b81a 100644
> --- a/kernel/printk/sysfs.c
> +++ b/kernel/printk/sysfs.c

[ ... ]

> +static ssize_t loglevel_store(struct device *dev, struct device_attribut=
e *attr,
> +			      const char *buf, size_t size)
> +{
> +	struct console *con =3D dev_get_drvdata(dev);
> +	ssize_t ret;
> +	int level;
> +
> +	ret =3D kstrtoint(buf, 10, &level);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* -1 means "use global loglevel" */
> +	if (level =3D=3D -1)
> +		goto out;
> +
> +	if (console_clamp_loglevel(level) !=3D level)
> +		return -ERANGE;
> +
> +	/*
> +	 * If the minimum console loglevel (the third field of kernel.printk)
> +	 * was raised, don't accept a per-console loglevel below it. This is
> +	 * only checked here, so a level which was accepted stays as it is if
> +	 * the minimum is raised afterwards.
> +	 */
> +	if (minimum_console_loglevel > CONSOLE_LOGLEVEL_MIN &&
> +	    level < minimum_console_loglevel)
> +		return -ERANGE;

[Severity: Low]
Can these plain reads of minimum_console_loglevel race with concurrent
updates through /proc/sys/kernel/printk?

Writes to /proc/sys/kernel/printk update console_printk[] (including
minimum_console_loglevel) locklessly via proc_dointvec() ->
commit_conv_vec() using WRITE_ONCE().  Under CONFIG_KCSAN=3Dy, concurrent
writes to both interfaces trigger a KCSAN data-race report.

Reading minimum_console_loglevel once with READ_ONCE() into a local
variable would match commit_conv_vec() and the READ_ONCE()/WRITE_ONCE()
discipline used for con->level.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D12
