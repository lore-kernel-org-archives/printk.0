Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975391;
	b=2vhklOc89Ge4nQmj7+rc4xSEzBSHwV4xyIFOYFD2/hWO/WAB1suX7TgqBbknYItN0J/e
	 a2t9VJ3ZzH0ytlcuC0d6JAT+elnd2G3bZiOO78Zcc/ae3fa6DYOT7P/AiuIlyiwQJRZMs
	 jsBM1OO9B7hVXGaNbv8adkQiyeIxmWbfe6/b9cQb8gFIOmoNuVFVFD2vLZVZX2Jacj/GX
	 CxQrigVctYpU6AhV99vynh0FEII6W2kZptGY74kKZRGmNV6u+NTQBpSTVfLD23kUXdokV
	 cbs58Dn7n9O7W1s/x5W1aoZaid4bsDtp2O72boG+40PiDTB1JXDUTXaL+2AOv2eheMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975391;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2e74VlazCSMkrbo3j8nNQwu7zUuD1bICXyzqsXvO/IQ=;
	b=4AssfYErGFmaTQ7UELbCXF0y9DFA4UPVFvjSlLVkL87zqIl24CDEAfN84sEJjlfkO9yX
	 rRxwhdm7oF0EXhJgNffnWwFeXe202/U/R/hFqC8FuD0P9BDMoanZleI6SVco0NvdITtad
	 QPyI6yZcIhox8Tsg4jheGd+Fo7DlV9GGCLFihkcBK9IdhpCEevKShBZyCr6Gbd57Ssbjb
	 1WMAtmn9pacf7XKlcemFQaZP/euHR8TgzJfL87XD2bYRqF1V5RSt/EDX/jn8iyt2ce4Xn
	 MFEjt/6zLs0mwGN8/mwaN9Cn6cr/eO6fvukFei1m/z4HeWqzGUHYJojKEX8b2crw2zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ADgpkcOf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18F9E606A327
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 07:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F9E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ADgpkcOf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DE9AE143D;
	Thu, 10 Dec 2026 23:49:36 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BD4CE3F7B4;
	Thu, 10 Dec 2026 23:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796975379; bh=w/FTprgSj42mbyU07Q+nS0EDw0d4q/dTlUoLSHWiQIg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ADgpkcOf8/9pLnnnD5fDJI/ay6R8ZCfCfmx4tuZCFnGpo2HqHUmsuDXT9PZzu+Ds/
	 0Oco14aVcQmU0PWuz4bJcq7UdzjaMuLs7Iy6i2A/CYBcKr9aEktC8YYW7R45g7KjuF
	 vtFJvPG28w2gUXyLkUSHkzTvxthmUCokUM0dErfQ=
Date: Fri, 11 Dec 2026 07:49:33 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: John Ogness <john.ogness@linutronix.de>, Petr Mladek <pmladek@suse.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	cix-kernel-upstream@cixtech.com,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>, printk@lists.linux.dev,
	linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] printk/nbcon: IRQ-side console flushing causes SCMI
 timeouts during resume
Message-ID: <axurDbZy_o9GOanX@pluto>
References: <axkojoXFqfR6LI0f@ubuntu>
 <874iclzceu.fsf@jogness.linutronix.de>
 <axp768dsfhNBI0vf@ubuntu>
 <87y09xxitd.fsf@jogness.linutronix.de>
 <axuZ4Axpj/f2TeIc@ubuntu>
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
In-Reply-To: <axuZ4Axpj/f2TeIc@ubuntu>

On Fri, Dec 11, 2026 at 02:36:16PM +0800, Jelly Jia wrote:
> Hi John,
>

Hi,
 
> Thank you for the explanation and the suggested patch. Agreed that
> recorded messages suffice for timing analysis of successful STR cycles.
> We still need the console to retain a diagnostic trail if STR hangs
> before normal console output resumes.
> 
> On Thu, 10 Dec 2026, John Ogness wrote:
> > ... only disable the IRQ for
> > the serial driver.
> 
> In our failure, printk runs inside a GPIO hardirq and under
> wakeup_irq_lock in pm_system_irq_wakeup(), with IRQs already disabled.
> The saved I-bit=0 in our original report describes the interrupted task,
> not that handler. Skipping nbcon's local_irq_save() would leave this
> state unchanged, so the pending SCMI interrupt would still be blocked
> while the handler drains the console backlog.
> 
> > Is this the kind of thing you are expecting or am I missing the point?
> 
> Our thought is to defer normal-priority nbcon output from interrupt and
> IRQ-disabled callers while console irq_work is blocked during deep STR
> with no_console_suspend. An IRQ-enabled task or console resume could
> print the buffered messages later, while fault diagnostics retain their
> existing behavior. We accept delayed serial output for those ordinary
> messages.
> 
> Would this be a feasible way to handle the reported failure, or is there
> an existing mechanism or a better approach you would recommend?

I maybe missing something and say something obvious/stupid now...

...but if all of this is needed for debug/triage purposes and the induced
SCMI timeouts are the only noisy issue (i.e. you are NOT trying to solve
the generic problem of the slow-down caused by the overhead of the flood of
debug message), cannot you simply raise the SCMI transport timeout in your
test setup using the available binding (arm,max-rx-timeout-ms) to a point
where you can debug easily without timeouts...because I assume this is
anyway not anyway something that will end-up in production.
(...also brutally patching desc.max_rx_timeout_ms in the related transport
 could make it if you dont have the binding supported in your kernel
 version)

Moreover, if testing with a huge timeout does not make the timeout go
away we may have other problems to investigate...(not that it is what I
am hoping for :P)

Thanks,
Cristian
