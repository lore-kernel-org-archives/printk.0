Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724409;
	b=j7BU1KspwfkcwXjYGtT9LuOyIXvejJVNtkBDJEyk0KAAL/X+nWtsCW6yvNOTB38OWm1g
	 rdG6mR0ZeOmeETouTKMA+8oB4IluYczywdz7C5ZxMxHSt42b80XuazUjZqdzMAPRkVBna
	 WFy7QkdEZstMOvLERYWsFAcj1mVMw+GSM6RBryM0cTwChtLoxopwASHa9iw+TRaQsM16j
	 Ccpp3m/D8+Ii0xRZScPK9XAknbZmuN1av/pToN9ddZg1bPtTL8KlBbaDmRac/Oq92hG7K
	 Rht0HuavsoI5Xr/Jnpv/tSBrDa/Nd/dDGlgVv9gL6r5IHI6UOmX71BJyPaFl6ETIiCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724409;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=mXy4g3vfNvu4Mstv/JgfvFcYUyCPAu1SLb6I48g3Lps=;
	b=HcsFj0s8bu2EGvAc2U3OjNQMZ9AqBh8fq7qLR6U+omlxJOaHREcYvEKwFFCtV3AB9DqI
	 zNvaT+TmCberL0e3scE5YH7v9BjS1MKGtfBUxjTuKd1d8hShx4bUOfFIoGRQWrTCZV9ue
	 ysH6w7hT+eheniXCJ665jyUoRdEnDrZNjjFIDYPO9bXSWQ6jjb9Cv7pFMLZW/GY+/Xs8f
	 NFwtPSYNdvgtoHRXPSbmmfWr0iJIg9tjXwPEO0lhId+18k2d/d7k537d9Bm9an7oBd8Im
	 Ub5v26O6J4WhVo23jFZM5agASr1hccuDseuNs7694ObkWRfXI/BChW1kShfWUuBr4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YyLEzaK0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bZnx0iIS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B759606A683
	for <printk@lists.linux.dev>; Thu, 31 Dec 2026 13:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B759606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YyLEzaK0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bZnx0iIS
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798724400;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mXy4g3vfNvu4Mstv/JgfvFcYUyCPAu1SLb6I48g3Lps=;
	b=YyLEzaK0yqcMc1SgqDYsRrVObdMyTWE/0i4Mp78yoIicPp57xS6SCqp76p4X7wOKo/vDjC
	87w7TBeRnO3fuZ2dI8N/xOrN1cEU7lkSE4EvQ4b30qm+fPY+i3P7bavo3WxBlWrzvU6Og1
	VsaMphMNv26vY7pmBD57Ny0srgcc3Qnira9YLv6BoND13LEi0/+rknejskAEOB5FTY0ECk
	kSNoFomCEhUT+pykVctTRPfVFxYjKq6qeLmjSN4x696t+0bYeuR/Vi139+BxHpqV+yPu1H
	RvU/skBbfVpriiohykGC/yOuvs1aGSuhvCGo8WVvQUkaVewvGWiz7gDPhYb8fQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798724400;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mXy4g3vfNvu4Mstv/JgfvFcYUyCPAu1SLb6I48g3Lps=;
	b=bZnx0iISYnOQJ4u/kemmBWZsmRghbl2sGButaIeqT9Xz895cFlcHEJEFrePScaqzUgONXq
	KskBes7nrelIOeAw==
To: Andy Shevchenko <andriy.shevchenko@intel.com>, Petr Mladek
 <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>, Sergey
 Senozhatsky <senozhatsky@chromium.org>
Cc: printk@lists.linux.dev
Subject: Re: An automatic new line with dev_*() printing macros
In-Reply-To: <azYM80-BH2_naTWn@ashevche-desk.local>
References: <azYM80-BH2_naTWn@ashevche-desk.local>
Date: Thu, 31 Dec 2026 14:45:59 +0106
Message-ID: <87ecaxmuvk.fsf@jogness.linutronix.de>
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

On 2026-12-31, Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> Not many developers of Linux kernel know that using dev_*() printing macros,
> such as dev_err(), add a new line automatically.
>
> This is done in the
> https://elixir.bootlin.com/linux/v7.4/source/kernel/printk/printk.c#L2320.
>
> The problem I am stumbled over that this behaviour is inconsistent when
> dev == NULL, id est dev_err(NULL, ...). In such a case the __dev_printk()
> chooses the simply printk() which obviously can't do the same.
>
> The question here is, do we still want auto new line or not? And do we
> want to align the behaviour for NULL-device? If the answers are
> - yes, we want auto new line
> - yes, would be nice to have the behaviour aligned

I do not understand why people are using dev_x(NULL, ...). But it
exists.

> I have an idea how to address that (not that I like it, that's why this
> email and not a patch). So, the __dev_printk() calls dev_printk_emit()
> in both cases (no plain printk() call anymore), but set_dev_info() does
> almost nothing, except assigning a new member (say struct device
> *dev).

You mean updating set_dev_info() like this?

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 5daa88fa724ab..e121ac0c37a8d 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -4953,6 +4953,9 @@ set_dev_info(const struct device *dev, struct dev_printk_info *dev_info)
 
 	memset(dev_info, 0, sizeof(*dev_info));
 
+	if (!dev)
+		return;
+
 	if (dev->class)
 		subsys = dev->class->name;
 	else if (dev->bus)


So we let printk have a dev_info, but it is zero'd out. I do not think
we need to optimize out the unnecessary memcpy in vprintk_store().

Also note that msg_add_dict_text() avoids adding dictionary text if it
has a length of 0.

https://elixir.bootlin.com/linux/v7.4/source/kernel/printk/printk.c#L689

John
