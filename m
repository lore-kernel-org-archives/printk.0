Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240146;
	b=gT4I7K0xvH+u6ycUFqGaA0bGD14gIBpGLpqVdpdH+w46ZO9T/VH8ZSOXVqJaEs+AhBPS
	 KWlb7Mf2wiXIbcVniHE9udzZ2VbCAqCcFHI0lbhi8GCXB4PBjyLjyZ8h7+W62sXVll66r
	 I6XhYC18dPfeLEFu3l1usYcmG5TaeuRJHi9R1S++bsmK3D1bcZjOaLGmwHxIoc4qvmsAe
	 H0eWwHsvVw9PpNVIgnjTlsWBCpqa+7B2sRHOq/i+GEr6/DEI54OkLANYPD3cHT7huidFc
	 aCDk8IIcMx/eC7JhquZjiVG9Ov3EQE81BMp/NW6KXhOEMw9FSq7Ou6zSKDcCJLOZOcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240146;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=qQbBhek8jm5UdTpqOz/GGs0fchZIYmWNnAyFGBkWTlY=;
	b=41y7kQcPpzJBY7TmMdQ/YaJaP0ZYdRdSmcr4jAQtNF9JUV4F12pPEl5Ndp10UT2djzV7
	 wX3RE/o881BGhLLnesox9sFMhaLGPi2jYjFzP85L2XM6E8F2HjRGbk19NmQNWFkIiBQqZ
	 j+vn9UACVxXGvmd/1bbr7xT0rh7/QHUgsmUBcYYhoShxLJMAWJBCdMT7ceRY/tSqCDdC2
	 SYh39A9Pjb2PgouTdohLUncC6cuLqWaq29PM0PnkZ+W06YWJkYkVe57r0XK+IqKVRbPsL
	 EaLlNUXnxE7IaVTavmzvaJR7u2t1LUMHYK+XXuOs6pXK+GykIn9W988tGsq/xQh6EBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=q27w1hxK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NMBfLSNg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB04606A31D;
	Mon, 14 Dec 2026 09:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=q27w1hxK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NMBfLSNg
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797240144;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qQbBhek8jm5UdTpqOz/GGs0fchZIYmWNnAyFGBkWTlY=;
	b=q27w1hxK5cXslCjGsddHI0SKCglxl62q21R2MpgPVy9Ac8SjyQ6IS/MBXEIlOHLKchXqCr
	c8Fj2/+ZdAmKcuIwdxcuWpOPGZV1HR3rbg27drJUXHObpH8UmOpg4n7rJ2Z1uqhvJM6eJ3
	JqfB/NOzJfvso2uV2RjmSdzvoXqmj3uQPyoWzN4DEHF3PhHftzIsXcyUN0yJISsSSZlVm0
	Nilh/1+dPWR2y1iwnT6zfx4vmXiPkvf8NyRevMD+uKXIeDAnHB3gwUnW3kw5gBWjiXhyvF
	WuAhKkpS6xt+BdPHGNXSgIdd4cAxr1UcPnmgzhiCm4dQt1Z74OnEUAUzmxouLw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797240144;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qQbBhek8jm5UdTpqOz/GGs0fchZIYmWNnAyFGBkWTlY=;
	b=NMBfLSNgqYjv7ugQNcMTS2pKcj5aysNUvnCSBGxVVGspyuRUq70toSP6TGK50SREIEUYbr
	kzAe0o7Qb4BK3OCg==
To: sashiko-reviews@lists.linux.dev, Petr Mladek <pmladek@suse.com>, Breno
 Leitao <leitao@debian.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Steven Rostedt
 <rostedt@goodmis.org>, Ryan
 Roberts <ryan.roberts@arm.com>, printk@lists.linux.dev, Gustavo
 Luiz Duarte <gustavold@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH printk v5 8/8] netconsole: Perform unsafe flushing on
 panic and emergency restart
In-Reply-To: <sashiko-outbox-267786@kernel.org>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
 <20261213041727.551897-9-john.ogness@linutronix.de>
 <sashiko-outbox-267786@kernel.org>
Date: Mon, 14 Dec 2026 10:28:23 +0106
Message-ID: <87bj6oi5dc.fsf@jogness.linutronix.de>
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

On 2026-12-14, sashiko-bot@kernel.org wrote:
> commit b4a4830d7104f3fdb3a6cb09173d106bdf17cbcf
> Author: John Ogness <john.ogness@linutronix.de>
>
> netconsole: Perform unsafe flushing on panic and emergency restart
>
> This commit sets unsafe_flush_policy to NBCON_UF_POLICY_PANIC_RESTART |
> NBCON_UF_POLICY_EMERGENCY_RESTART on both netconsole_ext and netconsole so
> that NBCON performs atomic unsafe flushing during panic and emergency
> restart.
>
>> diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
>> index 267254f046de9..77096bc7635ed 100644
>> --- a/drivers/net/netconsole.c
>> +++ b/drivers/net/netconsole.c
>> @@ -2695,6 +2695,7 @@ static void free_param_target(struct netconsole_target *nt)
>>  static struct console netconsole_ext = {
>>  	.name = "netcon_ext",
>>  	.flags = CON_ENABLED | CON_EXTENDED | CON_NBCON | CON_NBCON_ATOMIC_UNSAFE,
>> +	.unsafe_flush_policy = NBCON_UF_POLICY_PANIC_RESTART | NBCON_UF_POLICY_EMERGENCY_RESTART,
>>  	.write_thread = netconsole_write_ext,
>>  	.write_atomic = netconsole_write_ext,
>>  	.device_lock = netconsole_device_lock,
>> @@ -2704,6 +2705,7 @@ static struct console netconsole_ext = {
>>  static struct console netconsole = {
>>  	.name = "netcon",
>>  	.flags = CON_ENABLED | CON_NBCON | CON_NBCON_ATOMIC_UNSAFE,
>> +	.unsafe_flush_policy = NBCON_UF_POLICY_PANIC_RESTART | NBCON_UF_POLICY_EMERGENCY_RESTART,
>>  	.write_thread = netconsole_write_basic,
>>  	.write_atomic = netconsole_write_basic,
>>  	.device_lock = netconsole_device_lock,
>
> [Severity: Medium]
> Can enabling write_atomic() during emergency_restart() and __crash_kexec()
> cause a use-after-free on struct netconsole_target while other CPUs are
> still online?
>
> With commit 7eab73b18630 ("netconsole: convert to NBCON console
> infrastructure"), target_list_lock moved into netconsole_device_lock().
> __nbcon_atomic_flush_pending_con() invokes write_atomic() without calling
> con->device_lock(), so netconsole_write() walks target_list and accesses
> nt without holding target_list_lock.
>
> Previously, CON_NBCON_ATOMIC_UNSAFE restricted write_atomic() to the end
> of panic() after other CPUs were stopped.  With these policies enabled,
> emergency_restart() and __crash_kexec() run write_atomic() while another
> CPU can concurrently remove a target under target_list_lock only:
>
> CPU0                                CPU1
> emergency_restart()                 drop_netconsole_target()
>   nbcon_atomic_flush_unsafe(...)      spin_lock_irqsave(&target_list_lock)
>     netconsole_write()                list_del(&nt->list)
>       list_for_each_entry(nt, ...)    spin_unlock_irqrestore(...)
>                                       netconsole_skb_pool_flush(nt)
>                                       netpoll_cleanup(&nt->np)
>                                       config_item_put(&nt->group.cg_item)
>                                         netconsole_target_release()
>                                           kfree(nt)
>       netpoll_send_udp(nt, ...)  <-- use-after-free
>
> This can fault on freed nt or LIST_POISON1 before
> machine_emergency_restart() or machine_crash_shutdown() runs, hanging an
> emergency reboot or aborting kdump crash capture.  Target mutators would
> need to synchronize with write_atomic() (for example via RCU or nbcon
> console ownership).

Dropping netconsole targets is in task. Using scru here will avoid this
issue. Although I suppose the recent per-target registration work [0]
will address this.

[0] https://lore.kernel.org/lkml/20261110-netcons_one_console_per_target-v2-1-bebf45b2733f@debian.org

> [Severity: Medium]
> Can write_atomic() now acquire sleepable spinlock_t locks with hard IRQs
> disabled on CONFIG_PREEMPT_RT, or self-deadlock in NMI context during
> __crash_kexec()?
>
> __nbcon_atomic_flush_pending_con() wraps con->write_atomic() in
> scoped_guard(irqsave), disabling hardware interrupts even on
> CONFIG_PREEMPT_RT.  From netconsole_write() -> netpoll_send_udp(),
> find_skb() -> netcons_skb_pop() -> skb_dequeue(&nt->skb_pool) acquires
> nt->skb_pool.lock unconditionally, and __netpoll_send_skb() similarly
> acquires npinfo->txq.lock via skb_queue_tail() and calls
> schedule_delayed_work() without an in_nmi() check.
>
> On CONFIG_PREEMPT_RT, taking a sleepable spinlock_t under local_irq_save()
> violates atomic wait-context rules and deadlocks if a preempted task on the
> same CPU holds the lock.  On non-RT kernels, an NMI panic interrupting
> refill_skbs_work_handler() or queue_process() self-deadlocks before kdump
> can run:
>
> refill_skbs_work_handler()
>   skb_queue_tail(&nt->skb_pool, skb)
>     spin_lock_irqsave(&nt->skb_pool.lock)
>     <NMI>
>       nmi_panic()
>         __crash_kexec()
>           nbcon_atomic_flush_unsafe(...)
>             netconsole_write() -> ... -> netcons_skb_pop()
>               skb_dequeue(&nt->skb_pool)
>                 spin_lock_irqsave(&nt->skb_pool.lock)  <-- spins forever
>
> This blocks machine_kexec() from capturing a crash dump or wedges
> emergency_restart() before machine_emergency_restart().

Didn't these problems exist already with the legacy driver? I realize
this unsafe flushing is ugly. But it is not supposed to be worse than
the legacy driver. (And it is all temporary until we can get netconsole
to become a better nbcon citizen.)

John
