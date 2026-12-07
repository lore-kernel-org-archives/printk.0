Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619079;
	b=s/FjteTcpZV76mnjFR+3j/wM/53lHBf/b6Ml8lmidpprP7MFKlRr3KWQQDp/7GZ2ph6D
	 otr6lU1Cd6XrqUfr0y6O1TbNQ0W5vs2JM5DBnznAdqWmjlUZoILVl4lx6iNaoCfCTGLuo
	 aRvVFKiiv7BO9g2nBl6EruxpFI1V36nL2U+AjMdebVggX4xoZ/qe2EtIMPq6Klb6dSOnJ
	 +dUzFkqzBa8KygR2IxaymCXIGkoZh5Y0qngw+xT19qZc16CT758h5lk6RPUXsrGb+sl4Z
	 I+ynxU2AMJDM0RKgr8BEDBafwaol6yFpuQ7Ce1CGN38JUBWs53ZYY0u4sMeEx686nmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6kxxUrZ0eiYLDNlKqMG2Y1e7eaAFyOSn9R0GSJZVyzw=;
	b=3Z+BPFmvbJvGbm8FxV/TqCRNRSDOxlW+db9QreGTNwSmgo7jxOEt182mbHWCaONU02oY
	 S9d/jP95WMB6RJkVH66xNjNU1+HerERw36d6/OsotIHaFUOeRA4+sYhk4ZIuPyHqdI1gW
	 XHxdjAhOgZxT8KM1OMZeKkTBOiva1n8orG2vR1JBg0ljUR5uiqgGz4AdLJgp32/wYXgym
	 at6yBL38veXDwuZeIps2osgyDOHL0EvgVCZUXQfSsJMy6f58+O5MnJibzydNj+roTrDie
	 qq4JQSqo2Vf1fMY2RByytLxQ3n++5jcZJASJSsOHPYMpynUscHpSQlaBRSUiDb/igLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXfrAyh6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5599606A31D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXfrAyh6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6181F00936;
	Mon,  7 Dec 2026 04:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619079;
	bh=6kxxUrZ0eiYLDNlKqMG2Y1e7eaAFyOSn9R0GSJZVyzw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dXfrAyh6WxN3TWHEo5z8NwO4p048fRmGYsIfPn3ptoPgvMUc4iGGyW/HXMlPPcGH+
	 +5ZeJPQYaPS6UFmIs7r7mPmFsVq8/F0FSvjR87SEfX/K14K4YsGYggdlu5NXkqSZru
	 yKr9gUm4E2oRKvRpVz40XRbr18HvA3Q/KheoGXIpev0yNfmdm5xbFTOeAMmr0X7QXQ
	 6bEGi79lAvgMRWZpHmVteiaTH9/X7UOE2ndUCg2X7rpgvAOPdIDBuQZMu0jnY++Gvi
	 VCxs0vGsLw7I8t5b5+ISjSskMzxYZoBxNcp89ihJlVzcgGZlQtPaY549b0PYe1bE2R
	 FXpkZYOE2jZCA==
Message-ID: <sashiko-outbox-253301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/18] printk: Iterate registered consoles for delay
 suppression decisions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <1d31d23ffb33cc05170d84dcc2d688233f86b2d4.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1d31d23ffb33cc05170d84dcc2d688233f86b2d4.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:51:17 +0000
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
- [Low] printk: suppress_message_printing_everywhere() ignores unusable
  consoles
--

commit 698c4ac479aa48e6ddee2253e9ce55031a69fb0b
Author: Chris Down <chris@chrisdown.name>

printk: Iterate registered consoles for delay suppression decisions

This commit introduces suppress_message_printing_everywhere() to walk
registered consoles under SRCU and updates printk_delay() to skip delays
only when a message would be suppressed by every console's effective
loglevel.

Link: https://lore.kernel.org/all/aTrjHxZN_RpSw9lK@pathway/ [0]

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 98d1a0e366060..b2cbbbe5fa43a 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1374,6 +1374,41 @@ static bool suppress_message_printing(int level, i=
nt con_eff_level)
>  	return (level >=3D con_eff_level && !ignore_loglevel);
>  }
> =20
[ ... ]
> +static bool suppress_message_printing_everywhere(int level)
> +{
> +	bool suppress_everywhere =3D true;
> +	struct console *con;
> +	int cookie;
> +
> +	cookie =3D console_srcu_read_lock();
> +
> +	for_each_console_srcu(con) {
> +		int con_level =3D console_srcu_read_loglevel(con);
> +
> +		if (!suppress_message_printing(level, console_effective_loglevel(con_l=
evel))) {
> +			suppress_everywhere =3D false;
> +			break;
> +		}
> +	}
> +	console_srcu_read_unlock(cookie);
> +
> +	return suppress_everywhere;
> +}

[Severity: Low]
Should this loop skip unusable consoles with console_srcu_read_flags() and
console_is_usable()?

Non-printing consoles such as ttynull_console (with console=3Dnull, where
write is NULL) and suspended consoles (CON_ENABLED cleared or
CON_SUSPENDED set) remain on console_list.  Checking only con->level
causes printk_delay() to stall vprintk_emit() when no console can print.

Skipping consoles where neither console_is_usable(con, flags, true) nor
console_is_usable(con, flags, false) holds, as __pr_flush() does, would
avoid delaying on consoles that cannot output messages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D7
