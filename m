Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227489;
	b=w7cKOW8hWAo0Vj/jULFuyCafwOUWfnr/d6uGKh+Gw7E9ZgUgr3oLoAz+IACeuKUDPpML
	 w98DxKTrCr1UNqQYKYbSOKzpBdsf2azDNz9AhlayrDKOlg8GC+fuOJSU5kNzgI5XWzGNm
	 GnrOBR+7OeGh8UC0qDMz4b6Q80qPgJrzMVCLmjkKEwnwwzzMaUckLF0aRugR6W6ESmBLH
	 +mEdrrVj9tKgh3XVEkBrQ//8DfamMWp1KXK/MOJWouEJPaoZv+kJd0jJFVwgAJP7928pV
	 dtpOdwzEP2q8VMc8s6LKkhr8TVwnLc1vSdIYMJcZQ3EEGQFotbuXZjzYyKLMMvJPM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6cmC+GU+zEoQshh1AS/YeAUgx5Pb6JHmE8a2u1qxXo0=;
	b=1I6RCLn4+GZvGJb6lavZNVCh+RrBINQtO1OGweGf1eb0rpLN9CuTfCkLaBrCS2TIjxjt
	 DcjeUvjjUe7BwTpQuR9JX47tT+g2xgN6u/w7RAdFOcHgvNjTIlMikbDeOhAKVlgsvm+aQ
	 W6afBDk3m56LTkYMC+d7zsTyT2aD75eill1Yb6uJ5vT7zMEr2VwxSsdcjIxM5X0qnWdbp
	 gWqDJBm7NbwCAbiLqZ+LySGtusXoqIzISwCCnfRbLI7fkdNcLWHxw+06KuQPPzN1oJByf
	 EI6c/fqYXUkMwbt64WJPbgB1Zlf9bhR1S47+ux+jKsBIpTMKXQWevTVxj8Rc423Kdww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6ZchfUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB87D606A31A
	for <printk@lists.linux.dev>; Fri, 25 Dec 2026 19:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6ZchfUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB441F000D9;
	Fri, 25 Dec 2026 19:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798227489;
	bh=6cmC+GU+zEoQshh1AS/YeAUgx5Pb6JHmE8a2u1qxXo0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n6ZchfUDx2h8CAr0Q9t/7IJm1uZcTEQOxCbjh7p6WEs1DR9R2SxR7DWwG1Hd6gt91
	 +ke7Q71HDeAZVw++56CWy22jTq4XB6OMASX2y13/CopkePgTT/xJjF38z2yy02K+TP
	 fib+gpDCu86WmI/IUE6ckEYmphFx8IIAokeiQPnQV2PR6X8oAlbh9h/4fQCdc9hWV6
	 sAXXTDNWrJ9FoiQZ7ybM9LOjFprnfWDbmVlxhdnLl4gnoV6uhcuK+M6X/95YNoJbiK
	 7LZiFqnG1k0ZZaSi7Yy68jrZxZ+UaQ50TbbcNAX18N710Mb4VnkWLsIDNSzOOKE77a
	 I827vix9gzaHA==
Message-ID: <sashiko-outbox-288399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] printk: nbcon: Do not write the device context
 while the console is owned
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josua Mayer" <josua@solid-run.com>, "Petr Mladek" <pmladek@suse.com>, "John
 Ogness" <john.ogness@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>
Cc: "Eliav Farber" <farbere@amazon.com>, printk@lists.linux.dev
In-Reply-To: <20261225-nbcon-device-ctxt-write-v1-1-557e404b65f5@solid-run.com>
References: <20261225-nbcon-device-ctxt-write-v1-1-557e404b65f5@solid-run.com>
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
Date: Fri, 25 Dec 2026 19:38:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] printk: nbcon: nbcon_device_try_acquire() pre-check misses
  panic and unsafe
--

commit c7bfa8573397c84c7d54d631097c69f57ff9eece
Author: Josua Mayer <josua@solid-run.com>

printk: nbcon: Do not write the device context while the console is owned

This commit adds an early ownership check in nbcon_device_try_acquire()
so callers spinning on an owned console return before clearing
con->nbcon_device_ctxt.

> diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
> index 5f8afaca88665..4e35f125aee55 100644
> --- a/kernel/printk/nbcon.c
> +++ b/kernel/printk/nbcon.c
> @@ -1882,9 +1882,19 @@ void nbcon_free(struct console *con)
>  bool nbcon_device_try_acquire(struct console *con)
>  {
>  	struct nbcon_context *ctxt =3D &ACCESS_PRIVATE(con, nbcon_device_ctxt);
> +	struct nbcon_state cur;
> =20
>  	cant_migrate();
> =20
> +	/*
> +	 * Callers retry in a loop. Do not write to the cache line of the
> +	 * ownership state while the console is owned, that can starve the
> +	 * atomic state updates of the owner.
> +	 */
> +	nbcon_state_read(con, &cur);
> +	if (cur.prio !=3D NBCON_PRIO_NONE || cur.req_prio !=3D NBCON_PRIO_NONE)
> +		return false;
> +
>  	memset(ctxt, 0, sizeof(*ctxt));
>  	ctxt->console	=3D con;
>  	/* Keep in sync with nbcon_braille_try_acquire(). */

[Severity: Medium]
Can a spinning caller still bypass this check and write to
con->nbcon_device_ctxt during a panic or after an unsafe takeover?

In nbcon_context_try_acquire_direct(), a non-reacquire NBCON_PRIO_NORMAL
attempt also fails with cur.prio and cur.req_prio both NBCON_PRIO_NONE
when panic_on_other_cpu() && !kdb_printf_on_this_cpu() or when cur.unsafe
is set (which nbcon_context_release() preserves after an unsafe takeover).

During panic flushing, __nbcon_atomic_flush_pending_con() drops ownership
to NBCON_PRIO_NONE between records.  A non-panic CPU spinning in
__uart_port_nbcon_acquire() falls through this check and keeps writing
con->nbcon_device_ctxt, starving the panic CPU's LL/SC cmpxchg.

Using a stack-local struct nbcon_context and copying it into
con->nbcon_device_ctxt only after acquire succeeds avoids all stores to
struct console on failed attempts without duplicating the acquire checks.

The commit message also states that owned or requested are the only
failure cases for NBCON_PRIO_NORMAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-nbcon-devi=
ce-ctxt-write-v1-1-557e404b65f5@solid-run.com?part=3D1
