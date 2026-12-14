Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221879;
	b=sKI0jLV20TqD/LjNUjLTq33t7I+5hx7f+OZfblkovusYuJOMU+5OaRooc3VSq1aenUgW
	 huI9tMKcgPu9wmmnNR6q9ewsVXt7P0GVnOCT+tOj4POS4Ke2SBGAEt6jYS2DJK1tZ39fT
	 iyCF0mj67ATv0xyH6ZB+jsq/72F4k0D2Y2nLR2JOM+tYssldF3NEEkfUPZ9Qec2WsQWrA
	 r11wNYHOJ98QEfJQ+K4OMNCOMKNzcbf9hlNE1dkBM+0AFhJLpqWZH4wU0VRAlTTN25jMM
	 by9ovJoz9Y9f5z0zQRv1lDMRq1oIr9Gq41RrORaS8Luz9x6UJM96a9YX/TIFzNhL9iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M/VL8q9nAo9/g9WwsAl40YRJesbI5Y91VvvepPh27aE=;
	b=yv+RcjZYN4tP4ueJom+Txp6sk/nSIATEROk4FRNJwPq/XfWCfjGvOamS2lTvrP0E1p70
	 qP/gP+v3n00z1SRixZDIVtSSOYFNw0LwojsvgaTAxyuGEmHRsrU8K/mqHXga8vcH5eOJ9
	 2E8rzhaX+hIIVPWXWJ/XH4fjQL1gHDRK48/tF6gDJMOlLp2bp5+/iY6YofmE+80r0FxYp
	 /v/HuNk9XaBWRrKisFnUDvW/8UO/uy0LkzAgmuraJsjj7VowH/Bw162MspttCf9x4/V0R
	 JklN6NANbQE0kk0BIvtveUmZDTleT2GCWC6aNPxs29RT6NTgPM282KAu8QfeEM2v+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gi4Ik6XN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF03F606A31D
	for <printk@lists.linux.dev>; Mon, 14 Dec 2026 04:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gi4Ik6XN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67411F01563;
	Mon, 14 Dec 2026 04:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221878;
	bh=M/VL8q9nAo9/g9WwsAl40YRJesbI5Y91VvvepPh27aE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gi4Ik6XN4FITq8R8gLUqyk8GJZH5vlkygealPELifxYWaNXd9GOdfMCaaekgOimkq
	 eppgoH+YwPjgnF8UPDC6WjosNWOkjLGXOTKGLvATjrAG5vVpZFxDhnqdmUo8UFNBqY
	 bj68G/rXsxOUSTtMR3nYRJ/XjQjTygTK8j2K0LnGZ4pYJfUEHyTFRv8HyOFvtMgtk1
	 /baKLChSQCXx/wr64vG9AjYsSRm3SzwDWgxp1Q+5L0hylpru2I8wH+w5mItJHbr9xI
	 PDPKKz+E+038tsVKM8NB0qG3aK6tPX4Bhjxz0ER+pqcw0kfV6ZufERGK/OPJAlinb5
	 DxoGhCuBLj1Aw==
Message-ID: <sashiko-outbox-267786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH printk v5 8/8] netconsole: Perform unsafe flushing on
 panic and emergency restart
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Ogness" <john.ogness@linutronix.de>, "Petr Mladek" <pmladek@suse.com>
Cc: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Breno Leitao" <leitao@debian.org>, printk@lists.linux.dev, "Gustavo
 Luiz Duarte" <gustavold@gmail.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>
In-Reply-To: <20261213041727.551897-9-john.ogness@linutronix.de>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
 <20261213041727.551897-9-john.ogness@linutronix.de>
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
Date: Mon, 14 Dec 2026 04:17:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] netconsole: unlocked target_list walk and UAF in
  write_atomic()
- [Medium] netconsole: sleepable locks under irqsave and NMI deadlock in
  write_atomic()
--

commit b4a4830d7104f3fdb3a6cb09173d106bdf17cbcf
Author: John Ogness <john.ogness@linutronix.de>

netconsole: Perform unsafe flushing on panic and emergency restart

This commit sets unsafe_flush_policy to NBCON_UF_POLICY_PANIC_RESTART |
NBCON_UF_POLICY_EMERGENCY_RESTART on both netconsole_ext and netconsole so
that NBCON performs atomic unsafe flushing during panic and emergency
restart.

> diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
> index 267254f046de9..77096bc7635ed 100644
> --- a/drivers/net/netconsole.c
> +++ b/drivers/net/netconsole.c
> @@ -2695,6 +2695,7 @@ static void free_param_target(struct netconsole_tar=
get *nt)
>  static struct console netconsole_ext =3D {
>  	.name =3D "netcon_ext",
>  	.flags =3D CON_ENABLED | CON_EXTENDED | CON_NBCON | CON_NBCON_ATOMIC_UN=
SAFE,
> +	.unsafe_flush_policy =3D NBCON_UF_POLICY_PANIC_RESTART | NBCON_UF_POLIC=
Y_EMERGENCY_RESTART,
>  	.write_thread =3D netconsole_write_ext,
>  	.write_atomic =3D netconsole_write_ext,
>  	.device_lock =3D netconsole_device_lock,
> @@ -2704,6 +2705,7 @@ static struct console netconsole_ext =3D {
>  static struct console netconsole =3D {
>  	.name =3D "netcon",
>  	.flags =3D CON_ENABLED | CON_NBCON | CON_NBCON_ATOMIC_UNSAFE,
> +	.unsafe_flush_policy =3D NBCON_UF_POLICY_PANIC_RESTART | NBCON_UF_POLIC=
Y_EMERGENCY_RESTART,
>  	.write_thread =3D netconsole_write_basic,
>  	.write_atomic =3D netconsole_write_basic,
>  	.device_lock =3D netconsole_device_lock,

[Severity: Medium]
Can enabling write_atomic() during emergency_restart() and __crash_kexec()
cause a use-after-free on struct netconsole_target while other CPUs are
still online?

With commit 7eab73b18630 ("netconsole: convert to NBCON console
infrastructure"), target_list_lock moved into netconsole_device_lock().
__nbcon_atomic_flush_pending_con() invokes write_atomic() without calling
con->device_lock(), so netconsole_write() walks target_list and accesses
nt without holding target_list_lock.

Previously, CON_NBCON_ATOMIC_UNSAFE restricted write_atomic() to the end
of panic() after other CPUs were stopped.  With these policies enabled,
emergency_restart() and __crash_kexec() run write_atomic() while another
CPU can concurrently remove a target under target_list_lock only:

CPU0                                CPU1
emergency_restart()                 drop_netconsole_target()
  nbcon_atomic_flush_unsafe(...)      spin_lock_irqsave(&target_list_lock)
    netconsole_write()                list_del(&nt->list)
      list_for_each_entry(nt, ...)    spin_unlock_irqrestore(...)
                                      netconsole_skb_pool_flush(nt)
                                      netpoll_cleanup(&nt->np)
                                      config_item_put(&nt->group.cg_item)
                                        netconsole_target_release()
                                          kfree(nt)
      netpoll_send_udp(nt, ...)  <-- use-after-free

This can fault on freed nt or LIST_POISON1 before
machine_emergency_restart() or machine_crash_shutdown() runs, hanging an
emergency reboot or aborting kdump crash capture.  Target mutators would
need to synchronize with write_atomic() (for example via RCU or nbcon
console ownership).

[Severity: Medium]
Can write_atomic() now acquire sleepable spinlock_t locks with hard IRQs
disabled on CONFIG_PREEMPT_RT, or self-deadlock in NMI context during
__crash_kexec()?

__nbcon_atomic_flush_pending_con() wraps con->write_atomic() in
scoped_guard(irqsave), disabling hardware interrupts even on
CONFIG_PREEMPT_RT.  From netconsole_write() -> netpoll_send_udp(),
find_skb() -> netcons_skb_pop() -> skb_dequeue(&nt->skb_pool) acquires
nt->skb_pool.lock unconditionally, and __netpoll_send_skb() similarly
acquires npinfo->txq.lock via skb_queue_tail() and calls
schedule_delayed_work() without an in_nmi() check.

On CONFIG_PREEMPT_RT, taking a sleepable spinlock_t under local_irq_save()
violates atomic wait-context rules and deadlocks if a preempted task on the
same CPU holds the lock.  On non-RT kernels, an NMI panic interrupting
refill_skbs_work_handler() or queue_process() self-deadlocks before kdump
can run:

refill_skbs_work_handler()
  skb_queue_tail(&nt->skb_pool, skb)
    spin_lock_irqsave(&nt->skb_pool.lock)
    <NMI>
      nmi_panic()
        __crash_kexec()
          nbcon_atomic_flush_unsafe(...)
            netconsole_write() -> ... -> netcons_skb_pop()
              skb_dequeue(&nt->skb_pool)
                spin_lock_irqsave(&nt->skb_pool.lock)  <-- spins forever

This blocks machine_kexec() from capturing a crash dump or wedges
emergency_restart() before machine_emergency_restart().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213041727.5518=
97-1-john.ogness@linutronix.de?part=3D8
