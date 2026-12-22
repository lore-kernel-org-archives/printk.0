Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955949;
	b=aWSMzgvP1jD1F97bFqAsjgQ31Wn8K7kE1qYEB2k/LgO0KQ5pRWsDGPffazYMvAgTHHpW
	 q71Dk9BB3rVaUWjgfzZhkJc+RIXBkFIsbG/fblIkrR/uDEAmeHWNUvU3jmXpgZeBLw+oW
	 rk1Y3r7l/7c6NoGDeX1Cx/wH0P3g4HSlQVM2JQsvtxGGec8iankW9uTvLMCvqJaQHDusG
	 eh9OQ0ClaZkZblnraRdIdmVYQUKILX8RVoYg7zfYYKwwu91nwzdh0/AbZssK1eedclYmG
	 Z2Saszzd/mAU17aSTcJz4dnywcK7td1o4wbCNZPjfY/pBDuH5xGNkFVpj/Yv9PXau5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OFlCU4EsI3ICPCGUtE97SB0aJtEpci/IgipswMdFQwg=;
	b=b2YtDZ0eSHhewzIiTmaH9bLJhqiTz4/Z5NdYroCkmKR4qH7zeD6JafdlCbAn1tMqUv8W
	 EeALzYF4avcmgQ1Ox1/iHEQ1dsNV76igVP2aiDBBcHsMhuWDg4IB8buesUpciC+Oaq6Up
	 HK60gA4NpOrrjcgrzLUygiovsj19ZU9KPpsFt8s5FfuQPrIGjSeQFBUSXEs+WEEq/rNs9
	 jOFeZtlQHHDhMF34fenfV9Doo+6QD4wksoFghLaakAKRaBa0T/nUARfVf5qKcYhtYy9Qk
	 xEYITtlOYBzG6XcNtu5OcK54cpt0wl0cz5tqC4712SPhdeXQWRWT6Y3udv3O3eNX9Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UjzP9Ps1;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FF7606A33E
	for <printk@lists.linux.dev>; Tue, 22 Dec 2026 16:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FF7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UjzP9Ps1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so6167895e9.3
        for <printk@lists.linux.dev>; Tue, 22 Dec 2026 08:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797955947; x=1798560747; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OFlCU4EsI3ICPCGUtE97SB0aJtEpci/IgipswMdFQwg=;
        b=UjzP9Ps1tOdcahk6Am8aUelIkSE8W6l9dzk9H/+dJSqU+fF2rs2Puy4VL7B4k0JEQ5
         AZfOkDt5urXGlR4wzlKx/Oo2paoSqYpstkuRzV69qkPEtMtjuYd0egyO/bBm9mBpFBSq
         lqxI0kQalZiEoeK2J1yuV8oTWq4s5WIbDTD7F3jvaU0uxW9Dl4MB0Z+M2wPgXrsaQUIv
         3kF7BxdTapMGhVmg7ZgRHu06AVeoKghnthJSTQ1CeXQYprht9wNbRpDsBaTvWG/lVtzB
         JFzfkNNe5R/5EmZH3K9FpxlNBR1ZAPvdYOpfvON2DmEgj7y564GqmRod036/fVwSHBCB
         rs5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955947; x=1798560747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFlCU4EsI3ICPCGUtE97SB0aJtEpci/IgipswMdFQwg=;
        b=BldARo2mRuF/icVwSN9S/jF9F/aM0yeg2tlPWDVC6OQI24WfBFyFmv2O7RoZoLcr0a
         MGMMO1leW9isMphBPC+F/HArElnowNFjRUttqhlpQLVZ8CFUk0miTsz60KtSpnxrJq/I
         EY8eNLAP1ZgHtNROQpx6ygBQcEVtjhxYFXmsuxjcIcYF4uKZUoMr6Q7RdsD74c982DuS
         c2fBlPUO7DGc0ATnSPMetugAWJ8dlnaXtWDJFhy6IdsNYd6z3MQl85WOHt6Zxqu+kHEx
         ZrH4GE6eoIBRWebZMf5sqyEjMwjGswE7+ga+m9m7bkgVdPzqN8cQwT/fUmtAOTXso08U
         Sfuw==
X-Forwarded-Encrypted: i=1; AL+hErETB9h1fR1C0dCeuP9nXwQvEh9NoiYJTNOjz5Ni/ITLMdhKfg2FdKEgWuwLjJZsSN1y/EbVQlU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGJ6MJCqnF3z0DE1Tp7L4LDRbRuZTwHNGCi8xkLpI7qBQjU6vsV
	T+PYzE+mEFRtiGGOy1muiH4H5EF9KWq7BhDgB8Ix+DZyPMpaY9x8lQwVZWAKLcBWDMA=
X-Gm-Gg: AZFdTZfyPlO6KmfhCNxtcgECYGwQGQHoLLP9CdRf8H5vhogJ7narLEl2r1QGY7wOcIm
	aKjOqOk/yMlUv/qzXz2Em2SgdqzMjCZDp1BK6kSMc0adckoTa9Y7MvKaER0l3VuHeOGmThiCi9e
	RmVcoRExFWWbefzLCp8AS7HcsTYXwpPLIE2Ac92uYwD8MTW5URhbcGCGRWunWcixtCmduG686bT
	ZGCbt6sHQPKJB+IcosxJlqJtJmjhlr2+TNKsMz77Ze8AG1rum/5+6N5nMaYfaGS0JtDEiZv45pQ
	+/xStgoTejOP6BxtOEhNKcYVyuexzT9rUlrgOg9nU+Z2e5PjCODGX669QeMaPzPZEJ8F/HMFUs0
	twvc+j85IYJ87zSjg8yrI/JMLqJ9gN6bqvA2XhIQP7gSXoBbE0TdzJHEdjBQuiAwhO09Naf3DUX
	512eVqQSvJ26ly78PgX+82AvuawQ61FGJFC1LjgX+6MbNvmbtxidGw8IbDFTlQOovRxM36NNdKp
	2CkvxGvsZ39F7eEklMWLx0zex4gy7tcWu1MXpna7TUEBUYIFDWOY2uEtlB5jKnAMZEy8X2mLhPJ
	3t0H81AvpKmQ7oj3vsxXcqD3ZMpuWBJoRXNCpGr7kFmp78Q2DC7vujzqF6K9kVop0aHd0w9A+A=
	=
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr51136115e9.13.1797955947583;
        Tue, 22 Dec 2026 08:12:27 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm106455145e9.1.2026.12.22.08.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:12:27 -0800 (PST)
Date: Tue, 22 Dec 2026 17:12:24 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 00/18] printk: console: Per-console loglevels
Message-ID: <ayqhaP_JnQ0W08Bs@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <ayKUJxABGgdCBE_8@pathway.suse.cz>
 <aylC1ISoM7C5ECnq@chrisdown.name>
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
In-Reply-To: <aylC1ISoM7C5ECnq@chrisdown.name>

On Mon 2026-12-21 15:16:36, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >It might make sense to implement this change first. I proposed
> >introducing "force_minimum_loglevel" variable instead of messing
> >with the global loglevel. I believe that it might help to solve
> >some Sashiko complains about the related code in this patch
> >series.
> 
> Sounds good, I'll do that in place of the lock patch.
> 
> >Great catch! I think that we want to do it everywhere
> >console_verbose() is used. So we could do:
> >-		console_loglevel = CONSOLE_LOGLEVEL_MOTORMOUTH;
> >+		printk_force_console_enter();
> 
> Agreed on doing it in console_verbose(). The problem with
> printk_force_console_enter() there is that nothing ever leaves that context
> again :-)
> 
> From some testing and code reading, after an oops which the machine
> survives or a lockdep report every later record is forced onto every
> console, and dmesg -n and dmesg -D no longer have any effect. Today one can
> at least lower console_loglevel again afterwards.

I see.

> How about keeping the loglevel bump and setting ignore_per_console_loglevel
> next to it instead? Every console then uses the raised global loglevel, and
> both can be put back afterwards. That seems to work pretty nicely in my
> testing.

Another solution might be setting the "ignore_loglevel" value. It
should have the same effect. And it is just one setting so it would
be easier to revert.

> I'd still prefer to do that on top of v10 rather than in it, but please
> tell me if you'd rather have it in the series.

It would be nice to keep console_verbose() working even with this
patchset. And setting "ignore_loglevel" or
"ignore_per_console_loglevel" should be easy.

But feel free to leave it for a later patchset. It will take
some time until people start using the feature, ... And this
probably won't be the only remaining problem.

> Thanks a lot for going through all of this!

I want to say the same :-)

Best Regards,
Petr

PS: The response time for v10 might be longer. Many patchses have
    accumulated during last three weeks. And I am already scared
    what I find in my mailbox when I open it in January ;-)

    Merry Christmas and Happy New Year!
