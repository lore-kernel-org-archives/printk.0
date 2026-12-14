Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237608;
	b=IW3K460IZBEUqN7mCy5TExuY6bE2NH0qs4YZs5A3oaBe2uLjeV4DGS/z8WSLVlNk5LIk
	 w8EFl3MR44xM2Sr8NSb8G984+dqa4LuuZ3KLntGja+HiH12q/kP5uE7bekhLcfh7mqdfC
	 Nk3oR4PgHnzHtFzJWdC5y9ybAaCWaLqntbhcN0jbRWUuszTVz6UjDLLxPnuORzcHMg64E
	 euHC7052c4xL7Lh02dKzOsuTAYvlW+fHTIQZZgzEiFlovOsqwSC80qqHrh8/Pnr71KOPC
	 04/E9mgK7yn7OOm30SPGsPQ/09M84NwC9l8kJcx8kaUbhCu6tQNGKHXYIVZtkYcHq1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237608;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=KaLfeJF9efnk4rqpJM08VL6lmuF5DmX4WtD4E4EQGOA=;
	b=naqmAVe846q3onYDELJa+WkDvsGTcBFQJpwd7v9fdmhi/tIOdBnG2iWN6XoEb5xdBmvu
	 38+mpdVlgM+HxbcpXrt9g8r3Dz/DIJXAf7sIKigiWZcSpTmxYVX7X9hCZGAJSHYA5P/g7
	 deX9BCWQM6d1fit2cfRjbrWiEJkoXIx8klkTDoKxNlDMefdjngo8IkdJFUUCN7VAs39vt
	 9mPqGrde0/oeUBBxtYEF/7HKbqOltVD3UIpfw6YjjXKaBM/SCt6dWCwqzpvoqyKPghTQ2
	 SnrnXbWbe2kKSBUnmBoMbfSbGqxm46HQMTrGIaxUIXIDcUSs1l+kDLmyY2dvJY9EyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SqwDt1GD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=y3ayzkr7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F788606A31D;
	Mon, 14 Dec 2026 08:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F788606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SqwDt1GD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=y3ayzkr7
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797237605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KaLfeJF9efnk4rqpJM08VL6lmuF5DmX4WtD4E4EQGOA=;
	b=SqwDt1GDi+z+a6atMvMTp1KxBcvZuEEKHYnFeCjPG6gsoa2qC4QFIbV7PzoT3hphgOqiJc
	GqUL8B9jD3tNaYWlmS3XLUBjpmFP2xTjaFZgB5hAfqkVrqkLM9xCzaOnZLeHbXtvOSikp9
	MrC18V2HFxHU5L9zSF1hVIe24XqHHFLd/0mvjnE+VwIPn7DhsXzlCy2RFybzUUyXK3JuE4
	y1k5NNSaHbKc8tasyyRrsd859ncGAl269QtRxttGIGn6o/WMDY6wBSAZxMJwSbgoa2EIxb
	BtUqxDHmoKlB2O+h0rH88XW7aIcL2d2EA3+Fe+GePoo7YLuBTuVxpIY1L3HdwA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797237605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KaLfeJF9efnk4rqpJM08VL6lmuF5DmX4WtD4E4EQGOA=;
	b=y3ayzkr7Q8WXtf+YjIAYbHI7DP/KqUoMr6LSHB6OFANlGuTFg6Gvd00RFb4IThOsAFz2l1
	iYf6IWl4jF0wKJCw==
To: sashiko-reviews@lists.linux.dev, Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Steven Rostedt
 <rostedt@goodmis.org>, Ryan
 Roberts <ryan.roberts@arm.com>, Breno Leitao <leitao@debian.org>,
 printk@lists.linux.dev, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH printk v5 6/8] console: Support unsafe flushing for
 panic/emergency restarts
In-Reply-To: <sashiko-outbox-267784@kernel.org>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
 <20261213041727.551897-7-john.ogness@linutronix.de>
 <sashiko-outbox-267784@kernel.org>
Date: Mon, 14 Dec 2026 09:46:05 +0106
Message-ID: <87ik0wi7bu.fsf@jogness.linutronix.de>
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
>> diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
>> index 396fe87b309ef..7eaaeb37a3661 100644
>> --- a/kernel/printk/nbcon.c
>> +++ b/kernel/printk/nbcon.c
>
> [ ... ]
>
>> @@ -1483,6 +1486,12 @@ static bool nbcon_check_unsafe(enum pr_flush_reason reason, bool *allow_unsafe_t
>>  	case PR_FLUSH_REASON_RUNTIME:
>>  		/* Never unsafe flush during runtime. */
>>  		break;
>> +	case PR_FLUSH_REASON_RESTART:
>> +		if (prio == NBCON_PRIO_PANIC)
>> +			ret = (uf_policy & NBCON_UF_POLICY_PANIC_RESTART);
>> +		else if (prio == NBCON_PRIO_EMERGENCY)
>> +			ret = (uf_policy & NBCON_UF_POLICY_EMERGENCY_RESTART);
>> +		break;
>>  	case PR_FLUSH_REASON_HANG:
>>  		/*
>>  		 * Always unsafe flush and allow hostile takeover
>
> [Severity: Medium]
> Should PR_FLUSH_REASON_RESTART also set *allow_unsafe_takeover when prio
> is NBCON_PRIO_PANIC?

@pmladek: What are your thoughts on this? I suppose for non-netconsole
drivers, the policies can only be useful if hostile takeovers are
included.

>> @@ -1698,7 +1707,7 @@ static void __nbcon_atomic_flush_pending(enum pr_flush_reason reason, u64 stop_s
>>  		if (!(flags & CON_NBCON))
>>  			continue;
>>  
>> -		allow_unsafe = nbcon_check_unsafe(reason, &allow_unsafe_takeover);
>> +		allow_unsafe = nbcon_check_unsafe(con, reason, &allow_unsafe_takeover);
>>  
>>  		/*
>>  		 * Include consoles with unsafe write_atomic() implementations
>
> [Severity: Low]
> Should the kernel-doc for nbcon_atomic_flush_unsafe() be updated to
> match the new restart policy?

Definitely! Will do for v6.

John
