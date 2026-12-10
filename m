Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897780;
	b=2+kEVEIpQU+m6wtRmSPJyq78F0IrcLt20UEgDQVMtqpEUHtwGpp9G2MijYjYvD7C0McI
	 CkeKatTz39Alqi9SjsUwyGPP99zx+6SSnTdPoQ80PHcNn8wDSm41RtmaHj1m+kTpdZdTl
	 TqtM41pto+GG/MSZ3XhI/S7tNTyRW9//uVQ+RnVlUgh33PpZNYb1gjQdBe2FxlQ41FSCL
	 kqUoBWcm2nxW3fU1BZDJx8GxrSxqlPYOTLY+cY1S+dnTAOpaCeRuEcNp8JfcVc7yyKJwI
	 zZJ3+rnuk9OIXA0pJfXKdW3YMxZ4ya3KCrMkT7SnV2XhbKTGwkh8/BtGtzvPyOmjNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897780;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HuzPr9i+JDKUwInVtSbGwWndKc2t34VtEwKqZK0GG1E=;
	b=fW9edQOuc2Arit2zjztshoiNxpI2DMQAbO8JnbztXwAJS977tp3K4HqonIKgQiZP1d+r
	 NDc1CYToZgmVAp8AHyj9N+YiBrugix7xFCkIS2izwpv7Qt5ZzXHjG3LLBSrcWDIPeS9qp
	 g2rqIKleQ4N1jQIcRSHk+k+pnGhkISNa7d52wxa7rWixMAn9V4sGqrPa17YAX40+q7apq
	 kFtoYg05dOu1Qh+oZ+mbpU47xjD3Wf5y7K06Kw/GdPJ+pO0+A15TcYr4CBfenKf77CN/z
	 UyCWfzhtSX0yT4nEr5c2HBSs1H3yKXwV8psBXAtaIG1tw/S8ADJLVs/u5YwSkpSqPXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ENDoQrr2;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C41B606A327
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C41B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ENDoQrr2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796897888;
	bh=HuzPr9i+JDKUwInVtSbGwWndKc2t34VtEwKqZK0GG1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ENDoQrr2rmGVz7FoXTFpbs3STh5NFkvoiaYnAeEq1WxiihePqW02Bfe7cYSoJf550
	 D1MXma9pL9WLP379HTUNuUXC8Oo7XuZVq61LSZoxj8u17KjGU3bsbn3LFzerOX3/Ev
	 kZ8i4mMuGDS/zePBmvq81xKi3rpUOJtYiL4i5iZMPxUx3fYp91SP2Hxyd043k1NO55
	 vj4ae3Jm5tiaRTRgPR1loFBKyr9GUcnJrgsR9TuxgPZCl/WyDBbtOLn3s83/ATNEQC
	 pV9g+2ePVurbg/jY9j+u3wObxB9U6cSg59QzTVKu5QUUr9TDfimAvOwqg6iORMAEwX
	 OEBoI/oVGsHfQ==
Date: Thu, 10 Dec 2026 18:16:11 +0800
From: Jelly Jia <jelly.jia@cixtech.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
	cix-kernel-upstream@cixtech.com,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>, printk@lists.linux.dev,
	linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] printk/nbcon: IRQ-side console flushing causes SCMI
 timeouts during resume
Message-ID: <axp768dsfhNBI0vf@ubuntu>
References: <axkojoXFqfR6LI0f@ubuntu>
 <874iclzceu.fsf@jogness.linutronix.de>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <874iclzceu.fsf@jogness.linutronix.de>

Hi John,

On Thu, 10 Dec 2026, John Ogness wrote:
> On 2026-12-10, Jelly Jia <jelly.jia@cixtech.com> wrote:
>> We encounter SCMI clock request timeouts during suspend-to-RAM resume
>> on CIX Sky1 arm64 with a PL011 nbcon console at 115200 bps. The kernel
>> is vendor Linux 6.18.50 with both of these upstream fixes backported,
>> and the issue still reproduces:
>>
>>   d5d399efff65 printk/nbcon: Release nbcon consoles ownership in atomic flush after each emitted record
>>   9bd18e1262c0 printk/nbcon: Restore IRQ in atomic flush after each emitted record
>>
>> The issue occurs with console suspension disabled and verbose PM logs:
>>
>>   echo N > /sys/module/printk/parameters/console_suspend
>>   echo 1 > /sys/power/pm_debug_messages
>>   echo 1 > /sys/power/pm_print_times
>>   echo "7 7 7 7" > /proc/sys/kernel/printk
>>
>> The following snapshot is from 2026-11-26 16:16:03, running
>> 6.18.50-cix-build-generic #261125 (built November 25). An SCMI clock
>> request on CPU5 timed out at 326 ms against its 300 ms limit:
>>
>>   Interrupted PC: __nbcon_atomic_flush_pending_con+0xc0/0x134
>>   Saved SPSR: 0x61400009, saved I-bit=0 (IRQs enabled)
>>   GPIO parent INTID404: ACTIVE, 317 ms since its recorded entry
>>   SCMI response INTID395: enabled=1, pending=1, active=0, routed to CPU0
>>   PM response ready at the snapshot: chfree=1, cherror=0
>>
>> Captured CPU0 per-CPU IRQ-stack unwind (ichain, dispatch to deepest
>> frame; original frame indices, stack offsets and symbol offsets):
>>
>>   ichain[0] (+0x3fd0): call_on_irq_stack+0x30/0x48   <- entered via call_on_irq_stack(): fp links back to the task-stack switch frame
>>   ichain[1] (+0x3fc0): gic_handle_irq+0x58/0x260
>>   ichain[2] (+0x3fb0): generic_handle_domain_irq+0x1c/0x28
>>   ichain[3] (+0x3f70): handle_irq_desc+0x40/0x58
>>   ichain[4] (+0x3f60): cdns_gpio_irq_handler+0xa0/0x138
>>   ichain[5] (+0x3f50): generic_handle_domain_irq+0x1c/0x28
>>   ichain[6] (+0x3f20): handle_irq_desc+0x40/0x58
>>   ichain[7] (+0x3f00): handle_level_irq+0x54/0x17c
>>   ichain[8] (+0x3ee0): irq_can_handle_pm+0xa4/0xf0
>>   ichain[9] (+0x3eb0): irq_pm_handle_wakeup+0x44/0x54
>>   ichain[10] (+0x3e10): pm_system_irq_wakeup+0xe0/0xec
>>   ichain[11] (+0x3de0): _printk+0x5c/0x84
>>   ichain[12] (+0x3db0): vprintk+0x28/0x34
>>   ichain[13] (+0x3d30): vprintk_default+0x38/0x44
>>   ichain[14] (+0x3d20): vprintk_emit+0x1c8/0x2bc
>>   ichain[15] (+0x3cc0): nbcon_atomic_flush_pending+0x20/0x2c
>>   ichain[16] (+0x3c50): __nbcon_atomic_flush_pending+0x144/0x154
>>   ichain[17] (+0x3be0): __nbcon_atomic_flush_pending_con+0xac/0x134
>>   ichain[18] (+0x3b00): nbcon_emit_next_record+0xc8/0x29c
>>   ichain[19] (+0x3a70): printk_get_next_message+0x218/0x224
>>   ichain[20] (+0x3a40): record_print_text+0x64/0x1a4
>>   ichain[21] (+0x39b0): info_print_prefix+0xc4/0xf0
>>   ichain[22] (+0x3920): sprintf+0x60/0x88
>>   ichain[23] (+0x38a0): vsnprintf+0x20c/0x59c
>>
>> At T0 the active chain was formatting a record in vsnprintf(). These
>> UART output frames were only in the unordered raw stack scan (iraw),
>> not the active ichain:
>>
>>   iraw[+0x3b88] pl011_console_write_atomic+0x84/0x174
>>   iraw[+0x3b78] uart_console_write+0x50/0x6c
>>
>> This captured the IRQ handler inside printk record formatting, rather
>> than in PL011's fr_busy wait loop.
>>
>> Thus the task was interrupted with IRQs enabled, consistent with the
>> per-record IRQ restore fix. The wakeup IRQ then entered printk and
>> atomic console flushing with IRQs disabled. Its handler had not finished
>> at the timeout snapshot, leaving the SCMI response interrupt pending
>> on the same CPU.
>>
>> During PM, console_suspend_all() sets console_irqwork_blocked even with
>> no_console_suspend, so normal nbcon output falls back to atomic flushing.
>> The IRQ-side pm_pr_dbg() can flush the existing console backlog, not
>> just its own message. Restoring IRQ flags between records restores the
>> IRQ-disabled state of this hardirq caller.
>>
>> Other CPUs also generate PM logs through async_resume_noirq(). With
>> !ft.nbcon_offload, nbcon_atomic_flush_pending_con() can take goto again
>> to flush newly appended records as well. At 115200 bps, 8N1, a roughly
>> 90-byte line takes about 8 ms on the wire; about 40 such lines already
>> exceed 300 ms. Repeatedly picking up new records can extend this further.
>>
>> Code inspection shows the same relevant PM blocking, flush-selection
>> and retry logic in current mainline: console_irqwork_blocked,
>> printk_get_console_flush_type(), and nbcon_atomic_flush_pending_con().
>>
>> Is this normal-priority PM case already known? What is the recommended
>> way to avoid draining the console backlog from hardirq callers while
>> retaining no_console_suspend?
>
> Can you explain why you need no_console_suspend?

We need no_console_suspend to keep the console available while debugging
STR problems. We enable PM logging to observe callback timings and
wakeup information throughout suspend and resume, including the stages
before normal console output is restored.

> Are you trying to debug a particular suspend problem?

Yes. We are investigating problems encountered during STR testing on
this platform. The reported SCMI timeout shows that the diagnostic
output can itself introduce an additional failure: printk in a wakeup
IRQ handler drains the console backlog with IRQs disabled, delaying
SCMI response interrupt handling. This interferes with our debugging
and makes it difficult to distinguish the original STR problem from
failures introduced by console logging.

Thanks,
Jelly Jia
