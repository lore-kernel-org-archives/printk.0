Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599793;
	b=BrjKF3xG3Kb35Ne0lV1A2t71sUdiKAX/Vh9Eot1hpvvDi4BSvTGOnsstZeNqbWLSVKrq
	 VQJPEvev/+RRHNndu4hlmAVqEjQwQZG1Wm/OkjOrmrcmPBwSBZ87hFCC7qeSDqXdTk+73
	 1q5vDtFdZIXJIhihm3GgwEzHGTMJGeuHKHAnilkNoi3I0m1PPIICdwCRlexwCrKiIRb9p
	 l9XgRQO5FeoclBgCH27chNLz4gP6+n5zM6IaTf4bni7o59BoZ9Tpj9BpuzdCC5Xf5GAap
	 tNsmFgO24iROn/GR5qUAv1c0x270ef0k52hiR6NaxlM8NXTm+NEKtI2zbL1Put0L6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599793;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FiUkGEOWqOIQS9ltrP6/q2PXzDLflwZ6fBNuru3TMac=;
	b=rTV5iI0XyFCQ5k+55GhQbdLCphQ3/gMs8yM4Pw7ZgsZ2NC1LDpoS/dslShTL9nk1/apm
	 2TioTwgS1GFDKfsOF/SPWVJjhrYFAMnsfW3GRV8iB3M/QgVoRNhYmZWxSmiYDs5CTj/l9
	 457fDYfhoSKwZCmX/Vq3REaZPnMAOEAmg4QTjj5f4FjUo4FzjiKwU0/bEbCCboAFunxCK
	 1t7nD0P4Bdozew4y/vawsnYzSrNR9eebqwxw8iUYfHUZ6FeJkeZ1adRvH+NEM6wdT5UBU
	 fPRS/IaROy5HNFnhs9ZCG4skudZPCSaDwI9zc8NbzKBH/qaxuDqS2GBRKnvuEF2pRJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eIT0saz6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zaWZ0g25;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB82606A32D
	for <printk@lists.linux.dev>; Fri, 18 Dec 2026 13:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB82606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eIT0saz6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zaWZ0g25
Date: Fri, 18 Dec 2026 14:16:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797599791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FiUkGEOWqOIQS9ltrP6/q2PXzDLflwZ6fBNuru3TMac=;
	b=eIT0saz6kDLo64rDoM7rxbnTY+D7Hnxou320/GoSoxLdn8hsbVUYqgyDPuoUx2srv9Ojcs
	2Y1ow1iDXEAnqFIDf2Q1K3bzpIt/yScLkmDjO4S69nawUgRSGj55sj78WqZFhS3xPQu4Zw
	jqxw+vhcj84nToNgJa9nkdaBbM/nhYjPDhBSfE3gWNSQYMTeUBZ6Y1BDxxVSgsWn/D+7rV
	7y/xJWB/HBRz90hOhod6NAZDiH4sHtNsqgqliq4K8QC4EIXqPK8FMFIQ0Ij5JFcul0K0lv
	dZ66xGVCfuWCZRyXcYBApgwYkCNTRi/mNXZ6kjWwZWnEuL7nC4Gl1kT0c+MXvw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797599791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FiUkGEOWqOIQS9ltrP6/q2PXzDLflwZ6fBNuru3TMac=;
	b=zaWZ0g25mCcNd0XY2pIgjyIUpg3y8NwpzW0s03ZcDZRcYpUmoKX0IcoG6DoGGD419/M+x2
	RdNeB7pEJiUM8OBA==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, printk@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/vsprintf: Correctly format negative timespec64
 seconds
Message-ID: <20261218141232-5a238604-a46f-40b8-af87-187a59a03db0@linutronix.de>
References: <20261218-vsprintf-negative-time64-v1-1-8f84ce18302b@linutronix.de>
 <ayUmmvjo96-SwYdE@ashevche-desk.local>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayUmmvjo96-SwYdE@ashevche-desk.local>

On Fri, Dec 18, 2026 at 02:27:06PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 18, 2026 at 12:51:57PM +0100, Thomas Weißschuh wrote:
> > struct timespec64 can contain negative seconds. Currently these are
> > formatted as their unsigned underflow equivalent.
> > 
> > According to the documentation:
> >     The %ptSp is equivalent to %lld.%09ld for the content of the
> >     struct timespec64.
> > 
> > Fix the formatting to print signed values.
> 
> Or maybe just fix a documentation?

IMO this should work as documented. Everything else would be surprising.

> Do we have real life examples of something went wrong so far?

I ran into it while adding some debug prints in the timekeeping code.

(...)

> > +	static const struct printf_spec default_dec_sign_spec = {
> > +		.base = 10,
> > +		.precision = -1,
> > +		.flags = SIGN,
> > +	};
> 
> Isn't it the same as default_signed_dec_spec?

It is, but that is new in the printk tree. It was introduced in commit
6b33ba3e9d96 ("lib/vsprintf: Preserve the sign of seconds in %ptSp").
Which is just what I tried to do here. So please discard this patch.


Thomas
