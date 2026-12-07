Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618289;
	b=OFjTjYLeAthuXYKaxbY11rgF6QMLtqfRGjTyaTrEnEzunD1Qp9v1i2oU77HuMEUfJx/o
	 7hovNrT1GUES5qUjS8OfTMUcXISSU3/TUBKcDsd3dQfbVgwFImsEFnzCeS1K7P9xW3EpL
	 Q8SWFI7CcU8BTN+fRNj7pvmcxiTnEGDCACPt6pPrU9TI0cbYkbddxdr2o1f4swAwELN2p
	 7qpxOW264g1FnBvD7YwNGYctIrN4Q+uNIyU2xJ0eJuXfKKEpCKBN6U8Fct0CMDo6iUCOQ
	 +ZpL6T9SKaMDJV4IOgD/2iMKKp0tM1tVl+9Eg/8ElwpTS7EjSCQ157T8iJ8vJHDExpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zGKcOyhwwhH9GtcYqFKhf5neQcAK8Ek+jg3BHHvr8kM=;
	b=LDH41KuAT0OAB42XXIcNLzqC72kelE0vDfQYcwNUmQt1VsiKqYUwRETcEMxThELzEmDP
	 xpw5vU/nMGjKBZJWMYdZSLOhJ4RcHBac0e0TpPIZ2fUVW0WJ3sIO/fQXahvDwKPqr8Ofs
	 sdFN5HaKccfi/TfNwtgtAydLgYqcNh+msryFqj981IYGp+DcGNqVf+LZVury05PcuLaPe
	 /uUhKHtjt66uGvirJleSY6YVhfeU1hPM9VBHgdYCnv1GKfmrv1crRk717NtsUP6zvp59G
	 DJ4Ov+uMdkV4hVbT3O9BXuutJD+LojHtpOQ6+Z654WERG7PM1WCH2Dmo0dHBJ0E0/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKVO06Au;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE58606A33F
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKVO06Au
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C35D1F0093B;
	Mon,  7 Dec 2026 04:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618288;
	bh=zGKcOyhwwhH9GtcYqFKhf5neQcAK8Ek+jg3BHHvr8kM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GKVO06AusrOS4VHxO74Q2jbxIaZMIRk9bQLjkP+qmjVGySKTrm8Dt7wNykAE8mG4S
	 1REHXg70pKnXaNp2q2nVWO77ZSGEB2dGmUcwKL6V4HhcNAAQUnbPt1l4ylO9aj2+85
	 vdi2GW5TQlsUiXNz0aLTcJdtFuSAthPlSLHUP2Bf3goI6n0YQd4Awuynm5Gp4AnCZh
	 R4rKUnGxiQuKnUz2T+aLvQjaqNfD1DNxdHWrCVfgPwCYLpA6qIr1nYD0WAAruHXmi8
	 8AM3mkqHdLoHQoVL9xfYdLGKddwkk91x13aVdc9YnsvH0x2hfcx59S5rG31+lOoPMs
	 pbCGjgBeuNKTw==
Message-ID: <sashiko-outbox-253273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/18] printk: Add synchronisation for concurrent
 console state changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Petr Mladek" <pmladek@suse.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "John Ogness" <john.ogness@linutronix.de>, "Geert
 Uytterhoeven" <geert@linux-m68k.org>, "Tony Lindgren" <tony.lindgren@linux.intel.com>, kernel-team@fb.com, "Joel
 Granados" <joel.granados@kernel.org>, printk@lists.linux.dev, "Breno Leitao" <leitao@debian.org>, "Xuanqiang
 Luo" <xuanqiang.luo@linux.dev>, kernel-team@meta.com
In-Reply-To: <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:38:07 +0000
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
- [Low] printk: missing Fixes trailer for do_syslog() race fix
- [Low] printk: stale locking scope comment above syslog_lock
--

commit eaddefcc59f4f3cfb37c34423b9c055e9ba23e07
Author: Chris Down <chris@chrisdown.name>

> printk: Add synchronisation for concurrent console state changes
>
> The syslog actions SYSLOG_ACTION_CONSOLE_OFF and
> SYSLOG_ACTION_CONSOLE_ON currently run without any locking. This creates
> a race condition if two processes attempt to toggle the console state
> simultaneously.
>
> This race has existed for donkey's years, and it can already lose the
> saved loglevel, as shown below. Upcoming changes will introduce a second
> piece of state (saved_ignore_per_console_loglevel) to be saved and
> restored, which would be lost in the same way.
>
> Here is a demonstration:
>
>  CPU 0 (SYSLOG_ACTION_CONSOLE_OFF)        CPU 1 (SYSLOG_ACTION_CONSOLE_ON)
>  ---------------------------------        --------------------------------
>  // saved_console_loglevel is DEFAULT
>  if (saved =3D=3D DEFAULT) (True)
>    saved =3D console_loglevel (7)
>                                           // Race triggers here
>                                           if (saved !=3D DEFAULT) (True)
>                                             loglevel =3D saved (7)
>                                             saved =3D DEFAULT
>    // CPU 0 continues, unaware saved
>    // was just reset by CPU 1
>    loglevel =3D minimum_console_loglevel (1)
>
> The result is that the console is now set to the minimum loglevel, but
> saved_console_loglevel is LOGLEVEL_DEFAULT. A subsequent CONSOLE_ON call
> will see saved =3D=3D LOGLEVEL_DEFAULT and thus refuse to restore the
> original loglevel. The console is effectively stuck in quiet mode until
> manually reset via sysctl. Oh dear.
>
> SYSLOG_ACTION_CONSOLE_LEVEL also writes console_loglevel and resets
> saved_console_loglevel without the lock, so it can still interleave with
> CONSOLE_OFF in the same way. It gets the lock in a later patch, which
> reworks that case to restore ignore_per_console_loglevel as well.
>
> SYSLOG_ACTION_CONSOLE_OFF and SYSLOG_ACTION_CONSOLE_ON are only reached
> through the syslog() syscall, so they run in user context. That context
> is allowed to sleep, so acquiring a mutex there is safe. We also already
> make use of syslog_lock in SYSLOG_ACTION_SIZE_UNREAD and
> SYSLOG_ACTION_READ, so this is consistent.
>
> Reviewed-by: Petr Mladek <pmladek@suse.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a concurrency bug in do_syslog() where saved_console_loglevel
can be lost.  Should this include:

  Fixes: 1aaad49e856c ("printk: Restore previous console_loglevel when re-e=
nabling logging")

> diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
> index b2cbbbe5fa43a..df51a4fbf9c45 100644
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1900,16 +1900,20 @@ int do_syslog(int type, char __user *buf, int len=
, int source)
>  		break;
>  	/* Disable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_OFF:
> +		mutex_lock(&syslog_lock);
>  		if (saved_console_loglevel =3D=3D LOGLEVEL_DEFAULT)
>  			saved_console_loglevel =3D console_loglevel;
>  		console_loglevel =3D minimum_console_loglevel;
> +		mutex_unlock(&syslog_lock);
>  		break;
>  	/* Enable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_ON:
> +		mutex_lock(&syslog_lock);
>  		if (saved_console_loglevel !=3D LOGLEVEL_DEFAULT) {
>  			console_loglevel =3D saved_console_loglevel;
>  			saved_console_loglevel =3D LOGLEVEL_DEFAULT;
>  		}
> +		mutex_unlock(&syslog_lock);
>  		break;

[Severity: Low]
Should the comment above syslog_lock in kernel/printk/printk.c be updated
now that it also protects saved_console_loglevel and console loglevel
state transitions?  It currently reads:

/* syslog_lock protects syslog_* variables and write access to clear_seq. */

Keeping it in sync avoids misleading readers about what syslog_lock
serializes, especially as later patches in this series expand its scope
further without updating that comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796617059.gi=
t.chris@chrisdown.name?part=3D8
