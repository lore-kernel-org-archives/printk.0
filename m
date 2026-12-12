Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041365;
	b=Kws4rqvEeQER/aqiXqoEB6YCQIFwMG+8+QMl9EgtLTM3HdRwh2zYkknFL+AsMrg8qnXN
	 khgLi02mG0sPsIQzULsPlbNz94pR03/mLJJGCJRZK9gVd2psQX63G60cgqoFwMvjmY2ux
	 CYPQ8qud4Hq7cxYBUDM+RH96IDtImOm41KcCeTfyqcIjBfiz/gT6iFeTjWP+6rCSsIVvy
	 rRxrq74jONhctFpDGikhODXER+6e8fnz0qOp7Ft+QHyOrEUfVTUExdYOulkurUUK3rWj7
	 9LEcFc8IcQpZWKrgQHJh3OhEcjxP3XBiLFBj03SisxsxpLMaWFzg/2R90verb1dsdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041365;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K4Oj/oj8/1N/r0rQerfbTcTH7gPzJBxZSjP84re7huI=;
	b=DUrFSHYdAGBO2jPre4PeNcuFmWtFLLrJ1+gZLj4pQHsBdqaY306AkNfFZ/8emlZY+Wd2
	 nuFev6hIlNEf0Sqxmv33PzBLiSBsPWmWZT84h4T9j5zsOXnzqZDLdLDoAvkkiItVuVKPU
	 UHpz55Y3cDp2Uk2liT79wwSsSq3ozh98kaCoWRSO/yZLmE+Ej/OrJyORlqWL7DLEtcE26
	 z30eJC589SoBbhQRtIO0wZSw+fjYUngVV2JCsxUSRasArPzyIalhDXHv+0F21ATmI4goD
	 82W9llhINDmfmd5KlvW3hUXchJWvbBErwvlYVCxW8OTTV4jH0FkkbpaX/VIbc7TDuyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=dIYC9Gd6;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D347A606A334
	for <printk@lists.linux.dev>; Sat, 12 Dec 2026 02:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D347A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=dIYC9Gd6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797041469;
	bh=K4Oj/oj8/1N/r0rQerfbTcTH7gPzJBxZSjP84re7huI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dIYC9Gd6Jq2uvFP7FK+fnht8bWt8WBBHWWKGzqtPB6n8Q9dauZi6s2CygaGWjRvzW
	 AsRrwVolwsk9PIFw7sDJx27FVsSiG14rXepgFzUp3l1uPsOKvGr1fp2DUtFqhMYdkq
	 MDpiaHVjjM5AsU6IxAi1JPFVRmaAVyVI5p2QFEB3hf9fGjadvbOKplYqz8fbgK1Bz1
	 2KJSUdxmnQ+lTWt3IJCYsZRAHbrZYY60fSkgbGrTq2utny60uHebCP+xHJ/k0LYIIn
	 lmlrEmPI6KaX4oDG/1RTRv5JPyHLuALyeYkxd06/PW1JAslO11P0KM7NmacC+t4b5a
	 A4VAe1Iwm+tAA==
Date: Sat, 12 Dec 2026 10:09:11 +0800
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
Message-ID: <axysx4Am1hShZtRn@ubuntu>
References: <axkojoXFqfR6LI0f@ubuntu>
 <874iclzceu.fsf@jogness.linutronix.de>
 <axp768dsfhNBI0vf@ubuntu>
 <87y09xxitd.fsf@jogness.linutronix.de>
 <axuZ4Axpj/f2TeIc@ubuntu>
 <87qzfow5ra.fsf@jogness.linutronix.de>
 <axvL4679AYEnExLU@ubuntu>
 <87ld5ww0o6.fsf@jogness.linutronix.de>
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
In-Reply-To: <87ld5ww0o6.fsf@jogness.linutronix.de>

Hi John,

On 2026-12-11, John Ogness wrote:
> OK, how about this (untested) hack?

Yes, from code inspection, this covers the IRQ-disabled NORMAL-priority
printing path in our report. Thank you for helping clarify the policy.

Our requirement for STR debugging is to keep ordinary task-context logs
visible on the console if STR hangs before console_resume_all(), without
an IRQ-side printk draining the backlog with IRQs disabled.

Our more general requirement is to avoid prolonged atomic backlog
flushing by NORMAL-priority IRQ or IRQ-disabled callers, because it
delays other interrupts and can cause additional failures. Emergency
and panic printing would keep their existing policy.

Thanks,
Jelly Jia
