Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979678;
	b=lBK+TQBHB4Bp88hYFr0AIjUc41fPmY+KHqGMlo3ynkHZ+csNOOffSa9k8XZ7dVC3YL3k
	 rOfHzpNBx/zp9V7zAVc4QbctyNBvj6RByFxjNvCOYQ9POuxaQbeWNwe+a6MMNuSEQcQsw
	 kOeqhxxm1nyohSsKbf4g0nqp+7BA+bQWQm63NmfLxS+HKFisEcvw/uDJsH1NEkQJ8bggm
	 J2K5/R0dJmR8pWx7UKJVc0PfzsQLGjPtwTTUP71CnKfspQuc7ZhJnNxQvGxXUOWJh4Viu
	 vGdx5HAWiNVaOBRblhk0u8eBq2Cg1ax8v8mQRbA9vEsXqW9+1I7Ps8HRfPwdQ1Guu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979678;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=gXbnPsxvOnDPXuEfU2I4LMTMWDWWVbHOzALAeH62ejk=;
	b=VuVVgH6uY2EcAhvdm7OmnLJQXfxQhJ4+vCjB9XmPvs7vVvfUckqwzT6rI7he1wqUHQqH
	 o4hgEVx/jaAVPuiohBHHPr33SQAvNOY7nYV0WCLJT9j8l7BMxUH88mt4A8MPupN/FDyQD
	 QkJ36PZ5zh74hb+By+GhDsFTaIgsvVmU2gY28BetayYcL6fZQi+eAQMrxv3J19o/iS8UP
	 lUMLoj0ES3gkX68FLF+ELlt/8dnYldvt6GbA75C3tTIbIinpLt+vO+E7L0Uj/v0EwtjT2
	 EiO1iOyw79f4thcrEkwgIDoUwMy0NF401cDI9xlo9VxZSV5QuKOFPKC8Y5qC6A9DQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="c/hbctdW";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jgKiQlW9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D43B606A681
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 09:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D43B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=c/hbctdW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jgKiQlW9
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796979674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gXbnPsxvOnDPXuEfU2I4LMTMWDWWVbHOzALAeH62ejk=;
	b=c/hbctdWWik7M8VF401Xt3GtVWPmOFhzFN1lwltK30YXZqaWuv8CnSbJCFo+4b8qYuUuol
	FWLin7MdgVDYuOjIlwk6LkQMn7pm53wAK3+B4VIw+p1NE0NQ5B4I2MOiVjPLtn4Mo8C1Or
	QPRG7a/oE5clC4JVqzx5radxa1T5sV6bDeInldFGy9jmhzPHK+JJF9H2ZTLtitfWqumv4s
	qwJqvvlJknwYhT3zxgM+p061Ven2Nzq9eLQHiQSejDx+lGTok/d+vTrXd8TXJ4Z+pW+k3w
	1UjXJK4RjEyWjdReGqZdA5pKPN1qCzof/KIzvQUT+yiL6A97c920Q6+XgkkEDg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796979674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=gXbnPsxvOnDPXuEfU2I4LMTMWDWWVbHOzALAeH62ejk=;
	b=jgKiQlW92znYIHbOijMNMhceaJG8uw/VNh1Wq5eInll1H1fDNtUqcYWXgRabniMSzqJoKd
	gZr+uwF+wVbl2QAg==
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
 cix-kernel-upstream@cixtech.com, Sergey Senozhatsky
 <senozhatsky@chromium.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>, Cristian Marussi
 <cristian.marussi@arm.com>, printk@lists.linux.dev,
 linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] printk/nbcon: IRQ-side console flushing causes SCMI
 timeouts during resume
In-Reply-To: <axuZ4Axpj/f2TeIc@ubuntu>
References: <axkojoXFqfR6LI0f@ubuntu> <874iclzceu.fsf@jogness.linutronix.de>
 <axp768dsfhNBI0vf@ubuntu> <87y09xxitd.fsf@jogness.linutronix.de>
 <axuZ4Axpj/f2TeIc@ubuntu>
Date: Fri, 11 Dec 2026 10:07:13 +0106
Message-ID: <87qzfow5ra.fsf@jogness.linutronix.de>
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

On 2026-12-11, Jelly Jia <jelly.jia@cixtech.com> wrote:
> Our thought is to defer normal-priority nbcon output from interrupt and
> IRQ-disabled callers while console irq_work is blocked during deep STR
> with no_console_suspend. An IRQ-enabled task or console resume could
> print the buffered messages later, while fault diagnostics retain their
> existing behavior. We accept delayed serial output for those ordinary
> messages.

I think I am starting to understand.

You would like a mode similar to no_console_suspend where the console is
kept alive but you do _not_ want atomic printing when the CPU is in the
normal state. The atomic printing should only occur in the emergency
state (for example, if a WARN() is triggered deep in the suspend path).

This is certainly possible, but this is a new mode of operation that
would need to be specified somehow.

Just to be sure I understand, is the below (untested) hack what you
want? You still need to specify no_console_suspend, but it will not
atomic print in the normal state.

Note that if an emergency state happens, it will flush the full backlog
via atomic printing.

John

diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 85fbf1801cbe0..d9625ae8d8043 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -200,7 +200,7 @@ static inline void printk_get_console_flush_type(struct console_flush_type *ft)
 		if (have_nbcon_console && !have_boot_console) {
 			if (printk_kthreads_running && !console_irqwork_blocked)
 				ft->nbcon_offload = true;
-			else
+			else if (!console_irqwork_blocked)
 				ft->nbcon_atomic = true;
 		}
 
