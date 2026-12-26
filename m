Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313410;
	b=4TKTfCotlfJ1pRuqQj/9Q456mzHLwhh2s6hZyO1ZA0IFYZOI7I3JRufcjpe7X7wgT6pJ
	 Beq1nlwWss3SQDoVK39GNFcN1Mkj/RaiSH2pukPNEiqhZ/Z02Ncc6TAqfAuL4Yr0kWOPN
	 Txhu4qN9KRW5TwTMWLbG0sYYrxw+eLCsI0cD9yrcD2WfPkFdQ0OmO0c4nvMG8UShf9V2I
	 03mplocdbIu1uTI0WTFqJOLwcw9xXLwGBGqfsB2Iz8khTS0qCFdDxPPmto8mk6rqeUrZm
	 AtKp5rGwsMkweL9GR2PC58Jv2nuZWPD/gOmgfV6Rhefh8mzyQ7Ca6YVhs+faUWupCcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313410;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=1x5kdjNlE2OvvnVw2nik32kEbIvUAwwW0UrgwVJ0wEw=;
	b=i5xRky4NiXg549mDEe7NKQs3ioVL4zmvDCAs6KAg3OKOBgGOSh17eo/qOfdd4mi4dDan
	 eR9BfYnEsNQHSJKpgbnT2DsxHtrt7xoi1zl434Sju6CgNH2KlgjpsFhkCVfyC9N52u5jv
	 44CEf1MKwrkdwnDf3557DLbvpcGIG0K2YfaEzQAhdkqBT2qJyKVO7h6lfFEEDmrlxiUn1
	 tzp21Cm5zyyfWa8LGQH74y8DPhtFrCD88RCz5l/lMK0EzF31oapRNAWQfJ+ocefuf25oB
	 v1aKzbis2slfK0EYVJLVGk38S+89DjrlnTCY8mPUFvu3gxDYv9LLSdBFowgalCxiz3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=blEwoiq2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CAsLx+FN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE7D606A322
	for <printk@lists.linux.dev>; Sat, 26 Dec 2026 19:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE7D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=blEwoiq2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CAsLx+FN
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798313408;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1x5kdjNlE2OvvnVw2nik32kEbIvUAwwW0UrgwVJ0wEw=;
	b=blEwoiq2F8Va2TmnO2Vg41r5fVtR04nTJ3n+DhsWZXZkG8nRz3PvQX+0llRz0G0hH8BNa5
	PfJCb25aIjHS1vLV4x1lDqj5vNu69NmmHJ42jN5yRnq0zosjRJalVBXPnpJwBl7mZ2bBkq
	vSSX05MTqgWv5bZ93+1vIg4vaD9WrKbfcezalwb8TepvwNi47XQrWO1fkfoeQiNi2R1YNX
	fDx9+IFiaIXqV2pxS56/Pc5gLNdwKqJpKqQ6HSA+EygYFkqW3b84bTZk2QtfGW5vc9zRp/
	NzRYio1IJ/p7Xr4aST3mGVssqO+yIkl/bwkjRygr4qFKLhksmO78Q18dgolHnA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798313408;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1x5kdjNlE2OvvnVw2nik32kEbIvUAwwW0UrgwVJ0wEw=;
	b=CAsLx+FNUcK61oJ6VJuuOlmStplPVFgOqKqLahXxO3dLpUvXZoX99iRLE74CXzS8c06nDg
	qgGSY1sygDrVO8AQ==
To: Josua Mayer <josua@solid-run.com>, Petr Mladek <pmladek@suse.com>,
 Steven Rostedt <rostedt@goodmis.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>
Cc: Eliav Farber <farbere@amazon.com>, printk@lists.linux.dev, Josua Mayer
 <josua@solid-run.com>
Subject: Re: [PATCH RFC] printk: nbcon: Do not write the device context
 while the console is owned
In-Reply-To: <20261225-nbcon-device-ctxt-write-v1-1-557e404b65f5@solid-run.com>
References: <20261225-nbcon-device-ctxt-write-v1-1-557e404b65f5@solid-run.com>
Date: Sat, 26 Dec 2026 20:36:07 +0106
Message-ID: <87mrpr7scg.fsf@jogness.linutronix.de>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-25, Josua Mayer <josua@solid-run.com> wrote:
> uart_port_lock() calls nbcon_device_try_acquire() in a loop until it owns
> the console. Whether an attempt can succeed depends only on the ownership
> state, and the context in con->nbcon_device_ctxt is used only when it
> can. Yet each attempt starts by clearing that context, so a CPU waiting
> for an owned console keeps storing to shared memory for nothing.
>
> On arm64 the context shares a cache line with con->nbcon_state (offsets
> 176 and 160 of struct console), so these stores hit the line that the
> owner needs for its atomic updates of the ownership state.
>
> On v7.4-rc7 this made console output crawl and ended in hard lockups on
> LX2160A (16x Cortex-A72, no LSE atomics, PL011 at 921600 baud) booted
> with keep_bootcon. In that setup printk callers emit records with
> write_atomic() without taking the port lock, while systemd opens and
> closes the console tty and spins in uart_port_lock().
>
> Instrumenting pl011_console_write_atomic() showed a write of 184
> characters taking 973 ms, of which all 186 waits for the UART added up
> to 2 ms. The write completed 1 us after the waiting CPU left the loop
> to print a debug message. The remaining work in that function is
> nbcon_enter_unsafe() and nbcon_exit_unsafe(), so the time is assumed to
> be lost in their retry loops around nbcon_state_try_cmpxchg(). Without
> LSE atomics that compare-and-exchange is an LL/SC sequence, which fails
> whenever another CPU writes to the cache line in between.
>
> Read the ownership state first and write the context only when the
> acquire can succeed. Return early when the console is owned or
> requested, which are the cases in which nbcon_context_try_acquire()
> fails for a context of NBCON_PRIO_NORMAL, so the outcome of an attempt
> does not change.
>
> With this change alone the slow writes were gone, with the loop in
> uart_port_lock() unchanged.
>
> Commit 41d49668ac99 ("serial: core: Don't spin for nbcon ownership with
> the port lock held") fixes a different problem in the same loop, the
> endless spin during a panic on another CPU, by dropping the port lock
> between attempts. It still writes the context on every attempt, but at a
> lower rate, and with it alone the slow writes did not show either.
>
> The analysis and this change were made with the help of an AI coding
> assistant.
>
> Fixes: adf6f37d142e ("nbcon: Add API to acquire context for non-printing operations")
> Signed-off-by: Josua Mayer <josua@solid-run.com>
> ---
> RFC because the problem no longer reproduces since commit 41d49668ac99
> landed: 12 of 12 boots were clean with that commit and without this
> patch, on a kernel with lockdep enabled, compared to 3 of 3 boots with
> slow writes before. The attempts still write next to the ownership
> state, and I expect the margin to be smaller without lock debugging,
> which I have not tested.
>
> Based on v7.4, which does not contain commit 41d49668ac99 yet; the
> patch applies unchanged on top of it.
> ---
>  kernel/printk/nbcon.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
> index 5f8afaca88665..4e35f125aee55 100644
> --- a/kernel/printk/nbcon.c
> +++ b/kernel/printk/nbcon.c
> @@ -1882,9 +1882,19 @@ void nbcon_free(struct console *con)
>  bool nbcon_device_try_acquire(struct console *con)
>  {
>  	struct nbcon_context *ctxt = &ACCESS_PRIVATE(con, nbcon_device_ctxt);
> +	struct nbcon_state cur;
>  
>  	cant_migrate();
>  
> +	/*
> +	 * Callers retry in a loop. Do not write to the cache line of the
> +	 * ownership state while the console is owned, that can starve the
> +	 * atomic state updates of the owner.
> +	 */
> +	nbcon_state_read(con, &cur);
> +	if (cur.prio != NBCON_PRIO_NONE || cur.req_prio != NBCON_PRIO_NONE)
> +		return false;

I think this is a nice optimization, even if the issue has become less
visible.

I would recommend creating a helper function that covers both -EPERM
cases of nbcon_context_try_acquire_direct(). The helper could be used by
nbcon_context_try_acquire_direct() as well as this optimization. The
optimization can be used by nbcon_kdb_try_acquire() and
nbcon_braille_try_acquire() as well.

I am not sure how such a helper should named. Maybe:

bool nbcon_acquire_possible(struct nbcon_state *cur, enum nbcon_prio prio, bool is_reacquire)
{
	/*
	 * Panic does not imply that the console is owned. However,
	 * since all non-panic CPUs are stopped during panic(), it
	 * is safer to have them avoid gaining console ownership.
	 *
	 * One exception is when kdb has locked for printing on this CPU.
	 *
	 * Second exception is a reacquire (and an unsafe takeover
	 * has not previously occurred) then it is allowed to attempt
	 * a direct acquire in panic. This gives console drivers an
	 * opportunity to perform any necessary cleanup if they were
	 * interrupted by the panic CPU while printing.
	 */
	if (panic_on_other_cpu() &&
	    !kdb_printf_on_this_cpu() &&
	    (!is_reacquire || cur->unsafe_takeover)) {
		return false;
	}

	if (prio <= cur->prio || prio <= cur->req_prio)
		return false;

	return true;
}

Thoughts?

John Ogness
