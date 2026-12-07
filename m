Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618652;
	b=V+UeXYgm7u48aFqLKcycRR5hglp81XRxanvHPHYTc8yo5FcQHbjVZMMH1qPRCJzpwk+/
	 INx2BnurhhGlwy2DjxWDsALd3nyCJnYmI6jD5vjULIeBTbe0CDkX4Alf6qXKPBQEEF0uI
	 2QBnUSNjlyNtRJBT7K0yiGqoV+bzSgvr+B0KlwyivuOAOsgZ8xFi99nc/Bk8A51nL8J9k
	 nCaPGp9BmiW9NYpgO7AR0+/qaPTWRBveVckbaNPXJoEK7OkCE4bYP5o6oTxXnISCmmhsj
	 1lN9rNshRPlfUEQ0PoV2OoztZLQPc8l6+yn9TLNgr58TWr2vt7yyvFS+WT1G4xlGzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Y1kXrzadWahyXiAgVZUwUZD09QYfQdbTN87uPYhNFCo=;
	b=UX/ITdowPZeFImRXjhZ8zT8vR4BfY8Y9CHgKg95DAMtqzdQFH2Wa81IZAbDGPJa2By+L
	 W0Rnsw351hc6hSL/QoZqsHysijZfJhFBaChE05D3cd7YnOtb5PrqfXgraod1rcTT2A+YI
	 jnjrLYP6GxdZte5P4kOl1fvm+ucFsiorVxH/EYE3Da/KL3FvNHtReDxQbJLgASDI3UaEK
	 9ZjUPUEmSEfYFry9uHgup5UdLjaaeP7Hs6c/TckaGri9FSGWpkMfQjdx3Y1JCLTb8FSln
	 E/FTNFR7iOGBCAOVZIaQHU025cprx9Yui3gjq4A5MUm8Pa/uzuDW8Cr9CyNVetZ1hJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1gGqwb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4722C606A31D
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1gGqwb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28291F00A10;
	Mon,  7 Dec 2026 04:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618652;
	bh=Y1kXrzadWahyXiAgVZUwUZD09QYfQdbTN87uPYhNFCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z1gGqwb0PdkLoImUcLdP+Te+YeqZe30FxkeIY0gF8Pamfd1v46Ak8QVc9QpbQNTJg
	 gssfgkfJ8g0s3UNSd1I2u11b0q7azkfZLBDlKQBbuo7twZZr7yXMjTjDCmnNj9Pk+p
	 JD+wJU768kt+jPHOHTgPBlzAHGE2e/6EGK3cUCg+4JuQMnp5ZzG36N654n0AA3aeSS
	 mDZfQEeIkFbGjsxCBph647h1sEljpa7DNW4pelcwL0rgiy7OT2lWq/Xbmo2GRHWksS
	 pDmno3amGBD3cfB0950H6YMXyt4QQRO+ZRY/WINdvBhSTW+SLPzmWaNFK2sYpoXvWF
	 jWeZsOUubghtg==
Message-ID: <sashiko-outbox-253279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:44:10 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] printk: stale saved_ignore_per_console_loglevel in
  do_syslog()
- [Low] printk: misplaced pr_warn_once() check in do_syslog()
  CONSOLE_LEVEL
- [Low] printk: console_loglevel raised before restoring
  ignore_per_console_loglevel
- [Low] printk: ignore_per_console_loglevel restore gated on
  saved_console_loglevel
--

commit 4f6e4e983b459192ad3984b7cf9a0d3a13d91822
Author: Chris Down <chris@chrisdown.name>

printk: Toggle ignore_per_console_loglevel via syslog

This commit updates do_syslog() so SYSLOG_ACTION_CONSOLE_OFF forces
ignore_per_console_loglevel on, and SYSLOG_ACTION_CONSOLE_ON and
SYSLOG_ACTION_CONSOLE_LEVEL restore it.  It also adds a one-time warning
to SYSLOG_ACTION_CONSOLE_LEVEL when per-console loglevels are active.

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index 8437b8b1dbaeb..33549b1216bcf 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c

[ ... ]

> @@ -1915,9 +1917,24 @@ int do_syslog(int type, char __user *buf, int len,=
 int source)
>  	/* Disable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_OFF:
>  		mutex_lock(&syslog_lock);
> -		if (saved_console_loglevel =3D=3D LOGLEVEL_DEFAULT)
> +		if (saved_console_loglevel =3D=3D LOGLEVEL_DEFAULT) {
>  			saved_console_loglevel =3D console_loglevel;
> +			saved_ignore_per_console_loglevel =3D ignore_per_console_loglevel;
> +			saved_ignore_per_console_loglevel_forced =3D false;
> +		}
>  		console_loglevel =3D minimum_console_loglevel;
> +		if (!ignore_per_console_loglevel) {
> +			/*
> +			 * Remember that this path forced the override, so
> +			 * that the saved value is only put back if it did.
> +			 * An override which was already set is left alone by
> +			 * SYSLOG_ACTION_CONSOLE_ON. Module parameter writes
> +			 * don't take syslog_lock, so one made before the
> +			 * restore can still be overwritten by it.
> +			 */
> +			ignore_per_console_loglevel =3D true;
> +			saved_ignore_per_console_loglevel_forced =3D true;
> +		}
>  		mutex_unlock(&syslog_lock);
>  		break;

[Severity: Medium]
Can saved_ignore_per_console_loglevel hold a stale true value when
saved_ignore_per_console_loglevel_forced is set?

If ignore_per_console_loglevel is true on a first
SYSLOG_ACTION_CONSOLE_OFF, saved_ignore_per_console_loglevel stays true.
Clearing it via sysfs before a second SYSLOG_ACTION_CONSOLE_OFF skips
the save block and sets the forced flag with the stale true value.

A concurrent sysfs clear between the two reads in one
SYSLOG_ACTION_CONSOLE_OFF hits the same state.  Later
SYSLOG_ACTION_CONSOLE_ON or SYSLOG_ACTION_CONSOLE_LEVEL then writes back
true, leaving per-console loglevels disabled until cleared via sysfs.

Since saved_ignore_per_console_loglevel_forced is only set when forcing
ignore_per_console_loglevel from false to true, dropping
saved_ignore_per_console_loglevel and restoring false directly whenever
the forced flag is set avoids this.

>  	/* Enable logging to console */
> @@ -1925,20 +1942,42 @@ int do_syslog(int type, char __user *buf, int len=
, int source)
>  		mutex_lock(&syslog_lock);
>  		if (saved_console_loglevel !=3D LOGLEVEL_DEFAULT) {
>  			console_loglevel =3D saved_console_loglevel;
> +			if (saved_ignore_per_console_loglevel_forced)
> +				ignore_per_console_loglevel =3D saved_ignore_per_console_loglevel;
>  			saved_console_loglevel =3D LOGLEVEL_DEFAULT;
> +			saved_ignore_per_console_loglevel_forced =3D false;
>  		}
>  		mutex_unlock(&syslog_lock);
>  		break;

[Severity: Low]
Should ignore_per_console_loglevel be restored before raising
console_loglevel?

SYSLOG_ACTION_CONSOLE_OFF lowers console_loglevel before setting
ignore_per_console_loglevel, but both SYSLOG_ACTION_CONSOLE_ON and
SYSLOG_ACTION_CONSOLE_LEVEL raise console_loglevel first:

CPU0                                CPU1
do_syslog(SYSLOG_ACTION_CONSOLE_ON)
  console_loglevel =3D saved_console_loglevel
                                    nbcon_emit_next_record()
                                      console_effective_loglevel()
                                        sees ignore_per_console_loglevel
                                        uses raised console_loglevel
                                          <-- bypasses local loglevel
  ignore_per_console_loglevel =3D ...

Because lockless console emission paths do not hold syslog_lock, a
console with a quieter per-console loglevel can transiently emit
messages at the higher global loglevel.  Restoring
ignore_per_console_loglevel first avoids this window.

>  	/* Set level of messages printed to console */
> -	case SYSLOG_ACTION_CONSOLE_LEVEL:
> -		if (len < 1 || len > 8)
> +	case SYSLOG_ACTION_CONSOLE_LEVEL: {
> +		int new_level =3D len;
> +
> +		if (!ignore_per_console_loglevel)
> +			pr_warn_once(
> +				"SYSLOG_ACTION_CONSOLE_LEVEL is ignored by consoles with an explicit=
ly set per-console loglevel, see Documentation/admin-guide/per-console-logl=
evel.rst\n");
> +		if (new_level < 1 || new_level > 8)
>  			return -EINVAL;

[Severity: Low]
Can this pr_warn_once() fire on rejected calls and miss valid ones after
SYSLOG_ACTION_CONSOLE_OFF?

Because the warning runs before validating new_level, an out-of-range
call that fails with -EINVAL still emits it and permanently consumes the
one-shot latch, suppressing the warning on later valid calls.

It also checks ignore_per_console_loglevel before restoring a
SYSLOG_ACTION_CONSOLE_OFF override under syslog_lock, so a valid call
after SYSLOG_ACTION_CONSOLE_OFF skips the warning even though
per-console loglevels are immediately re-enabled.

Reading ignore_per_console_loglevel outside syslog_lock also races with
concurrent SYSLOG_ACTION_CONSOLE_OFF and SYSLOG_ACTION_CONSOLE_ON calls.

Validating new_level first, checking !ignore_per_console_loglevel under
syslog_lock after the restore, and calling pr_warn_once() after
releasing the lock would handle all three cases.

> -		if (len < minimum_console_loglevel)
> -			len =3D minimum_console_loglevel;
> -		console_loglevel =3D len;
> -		/* Implicitly re-enable logging to console */
> -		saved_console_loglevel =3D LOGLEVEL_DEFAULT;
> +		if (new_level < minimum_console_loglevel)
> +			new_level =3D minimum_console_loglevel;
> +
> +		mutex_lock(&syslog_lock);
> +		console_loglevel =3D new_level;
> +		/*
> +		 * If SYSLOG_ACTION_CONSOLE_OFF forced ignore_per_console_loglevel,
> +		 * restore the previous setting so per-console loglevels continue
> +		 * to work after administrators re-enable logging via syslog().
> +		 */
> +		if (saved_console_loglevel !=3D LOGLEVEL_DEFAULT) {
> +			if (saved_ignore_per_console_loglevel_forced)
> +				ignore_per_console_loglevel =3D saved_ignore_per_console_loglevel;
> +			/* Implicitly re-enable logging to console */
> +			saved_console_loglevel =3D LOGLEVEL_DEFAULT;
> +			saved_ignore_per_console_loglevel_forced =3D false;
> +		}
> +		mutex_unlock(&syslog_lock);
>  		break;
> +	}

[Severity: Low]
Can ignore_per_console_loglevel get stuck enabled when console_loglevel
is -1 (LOGLEVEL_DEFAULT) before SYSLOG_ACTION_CONSOLE_OFF?

/proc/sys/kernel/printk uses proc_dointvec without range checks, so
console_loglevel can be set to -1.  SYSLOG_ACTION_CONSOLE_OFF then saves
saved_console_loglevel =3D LOGLEVEL_DEFAULT while still forcing
ignore_per_console_loglevel and saved_ignore_per_console_loglevel_forced.

Because both SYSLOG_ACTION_CONSOLE_ON and SYSLOG_ACTION_CONSOLE_LEVEL
gate the restore on saved_console_loglevel !=3D LOGLEVEL_DEFAULT, both
skip clearing ignore_per_console_loglevel and leave per-console
loglevels disabled until manually reset.

Handling saved_ignore_per_console_loglevel_forced independently of
saved_console_loglevel !=3D LOGLEVEL_DEFAULT avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D11
