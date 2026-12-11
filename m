Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007061;
	b=l0nDi2V81o2zaBs2RbyJqjNPThvPhUI3gtpTZIHDZYxoVS6JFx8hlCRCi2xpki7ZWnTH
	 D10SAsfCJI82vE+KQEh7wz39p4LPFhjFZoWcjgRif4aNe+rGxwZlGzE7aEMxoty6nkfLX
	 unLzgoNT7rvMFwcg+VQ/QF/ea/jv0PSUqHuwLs8x+Q+mZzVeGQHnD/alg4QbFFO/o/vOv
	 4S4oyl2Q69zyqIDamc9qXZ7KEfChIOWTMTF/zt/ntlglOdWKlwKyNUkjqs9idT5uOwP6V
	 pFKbqYRp0XOoFdt5hRwnkDXBFAOd2SIqZ331uqkWBlJJ6RXxWEZSGmKnI1y5JCLM2eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ePow55O/p7yVf4d27s9fXP6TljchJBXTispNgD7QDxM=;
	b=z++poiq7QvDjiFR7Vur/U3WzrDR0fAsqGR7etbnSq/YNKVLi46DaJCZRRnGniaBWEsQp
	 3XF18+ay9Q28HWQQn11S3kFzwNfA35UMgwARdBlGLib7bu3ZPByYhGytq5vsaXvz6akbQ
	 jo1Zmbu57xGrcqc1nHjBVXqU1PjbVbJW0chcbwdpn2KgBWPcMIeeO3OoOC36FfQ6i/QAm
	 Qr60rB4Q+7x0A4cHKdl134ubW/e1zKQenvBvhXytdqF/JD5chVhdVzzYX57L+SgBjFSL6
	 TgUYtnFy9txD989cHLipx5VsqqAO4R+7SSl4AaRcLwKSQuQw9eJ7IMAfHEEgsTOeTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="dros/bHv";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E853606A31A
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 16:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E853606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dros/bHv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso11930465e9.0
        for <printk@lists.linux.dev>; Fri, 11 Dec 2026 08:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797007059; x=1797611859; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePow55O/p7yVf4d27s9fXP6TljchJBXTispNgD7QDxM=;
        b=dros/bHvXwMc6feWpyvlFRv5G0hxupZiImS+2Wp1JJqjyl1E6N10H9igIsC/szthEM
         tyGAxnG7/KlMWpjyoQlKs0VFxK32zzlUPCZzu+V4Mb0wayeKIyOXkeJW6poZxKhw9PYc
         18UHoQtpwzlid7LpInGay9nmh0IBaUQnmO7cCvld51VEiMX68YTAi2RyME5ZWip+ZoMP
         muN7IyXM7bVrx659nAu5YOTW3a4dlSAA30HD+6LNKZDynE6dbb9h0F0SQrL8x6FGhf3q
         BTCdirnetwSnmIijBipxRZwklLwQg6uKDZSTCAMNeNDTridwSEhZOJxhVPSJptVmZTLZ
         +b2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007059; x=1797611859;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePow55O/p7yVf4d27s9fXP6TljchJBXTispNgD7QDxM=;
        b=wez8hG//NYZIEOw571dUO5Hwv5Vb7bH2kcRONXl0V9C6ljwrzWENWgwNv284nSMY1K
         rnW7TbJPcTowgC1jFuahUDzyrm9l9/kkOx15Bm6ti6TbIxEAqccLXtMamt2H2avvUpC9
         Cq0OVOeyLbTCVVItvGwYWZCPFYEwgYiVI/UwM8EQWaXxNVgVSVNpm21o9NwQTbMTML51
         kjTo8iIoY6jLj04UDm6cbjDWqYR7fWQFDLcsSuhtzpaHfGq4vtQE0LeFSJanQDUg/Up0
         wzbRGmVwdw0mGfTL+okLAhtuSnJeKF0WW5UihMEC5IviHj4sSez/az2lVHvFvZw/zolH
         h1Ag==
X-Forwarded-Encrypted: i=1; AL+hErHZCN04M5981/XaF26S0NeupNuDaNT6p8Z3tcLLYITrjwemRczHIxWSttWpzjpBMId/Zxobhkk=@lists.linux.dev
X-Gm-Message-State: APuU4Z/X93khDf3JYSncBEu0jT8zJG2YKVE5VWWPRka5ytHxG2xBR69O
	y/xqdUhAVWre1r3SkvfNhM2e2aKm8C1oLiEmOqcmcLTH7nWzSpeQBQcS/gjvmaj4Jz8=
X-Gm-Gg: AZFdTZc/yw0cyE/tWopgX62TGr+zCq9aQ1SthELE33eJFExnHxOfNRbruB/mOOTpz2d
	fVk3oT7H01/ixCYjL6g4lPeqkNSttl4SUvxYC4GQ3RoHVHgERWnZEvP2FZX3BcEzs+MgwbKFohy
	MizR2Ajg0a5xBXC5QzxRVtHA8CI6fu0KWhozCFzLFQq4dIIQfG7TXQeNJKXd0cU2nIXQMimzzR1
	n9XrG60i/IQk3IldYa2Sq+03JWh530/+VGPUb9ucbfIvc5NK+MU9jxgE3E4vkvtbk90kofNz9TC
	dLxSePb9AlNiqPDdWX3rfe9Li/3vbIsGMNWMWOCwtpdeIhtrWJSe6EHIQVvI1nlhI5jBUljRwP/
	Ed1/KPybzzgqiq6JSra9v5ZxQPNx2FpUvJ6kts2dAs8XyNY3xmoBk4s3fx0KZE4/tr+FRr8/cUD
	Mg92C8wJAxWC12v/t4UXgNJOSLqod7IIft4aqVuNjXz3DBJnkyy98viPHNE5pYr6J2YOlly72kd
	xTNX9BNA4f+8wmcusMYZJNHAnEPv2NoHAenPPsF+WDEX6+e4/Ft0Mpg5o3CZESutNwlxSU+rjny
	BEM7fGkICUVsYnvqczCSBgxJWTpUKGX+6KrK1ElqaQ==
X-Received: by 2002:a05:600d:2397:b0:4bc:2675:3733 with SMTP id 5b1f17b1804b1-4bc27a12dbbmr46261255e9.15.1797007059440;
        Fri, 11 Dec 2026 08:37:39 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm6693807f8f.33.2026.12.11.08.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:37:38 -0800 (PST)
Date: Fri, 11 Dec 2026 17:37:36 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
Message-ID: <axwm0OuMqe9xqXSc@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org>
 <axtvrdTnNAbibY6V@chrisdown.name>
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
In-Reply-To: <axtvrdTnNAbibY6V@chrisdown.name>

On Thu 2026-12-10 22:36:13, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Can loading console_loglevel before printk_get_next_message() cause
> >console_emit_next_record() and nbcon_emit_next_record() to permanently
> >drop messages logged right after raising console_loglevel?
> 
> Hmm, yes, I think this is right. Before this patch the loglevel is read
> after the record, so a record stored after console_loglevel was raised is
> never checked against the old value. Now the printer can load the level,
> get preempted or interrupted, and then read a record which was stored
> after the level went up. It's a single record on one console and it takes
> some bad luck, but it's a regression all the same.

Honestly, I would ignore this race. The setting of global
console_loglevel and flushing consoles is asynchronous
and this racy by definition.

A reliable solution need another approach. This is why we
introduced the LOG_FORCE_CON flag for SysRq. It stores
the preference with the message.

That said, see below.

> Petr, John, the callers pass the effective loglevel because of the
> discussion on v6 [0], so I'd like your view before changing it. As far as
> I can see the choices are:
> 
> 1. Petr's first variant from [0]: pass con->level, and have
>    printk_get_next_message() work out the effective loglevel after
>    prb_read_valid(), with a special value for devkmsg_read(). Patch 10
>    already reads console_loglevel there for the sysrq records.
> 
> 2. Keep passing the effective loglevel, and accept that a record stored
>    while a loglevel changes may be checked against the old one.
> 
> I'd go with 1, but please do tell me if you'd rather keep
> printk_get_next_message() away from the per-console level.

I think about 3rd solution and passing struct console *con
in printk_get_next_message() instead. devkmsg_read() would
pass NULL which would mean no-suppress.

Motivation: We are just discussing another race against syslog
	interface, aka SYSLOG_ACTION_CONSOLE_OFF/ON. I proposed
	to introduce another global variable
	"force_minimum_console_loglevel" and do something like:

static bool suppress_message_printing(int level)
{
	int check_console_loglevel;

	/* ignore_loglevel has historically the highest priority */
	if ((unlikely)ignore_loglevel)
		return false;

	if ((unlikely)force_minimum_loglevel)
		check_console_loglevel = minimum_console_loglevel;
	else
		check_console_loglevel = READ_ONCE(console_loglevel);

	return level >= use_console_loglevel;
}

, see https://lore.kernel.org/all/axhNCyVB6UzOxJe9@pathway.suse.cz/

The proposed "minimum_console_loglevel" would cause overwriting
CONSOLE_LOGLEVEL_MOTORMOUTH and break devkmsg_read().

Of course, it would be possible to ignore
"force_minimal_console_loglevel" when CONSOLE_LOGLEVEL_MOTORMOUTH
is used. But it is another twist. And CONSOLE_LOGLEVEL_MOTORMOUTH
looks like a hack anyway.

IMHO, the solution with passing struct console *con (maybe NULL)
might be cleaner after all.

But feel free to disagree.

> [0]: https://lore.kernel.org/r/Zz3P_vDLiNNCLCQR@pathway.suse.cz

Best Regards,
Petr
