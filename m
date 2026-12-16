Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428311;
	b=zBgnmtnbPur2upsz9jmEiIIqOvtMxkSToBpFx76nkHcGKacXu+AnQs5ObaibB6ehXSL7
	 ZniOLr7HE0BhAqi6a7hh7wx2AvtY3tN4raXNoFpKXHFnTZ+JJ8jyHu/0BobgeEvtkf+oC
	 4oPt10OLiqJDVSrdJ0y8pDlTx6chL0Scm89owbaVH3LTuByDk4w8rQhv2eyvytCarprjI
	 v1Zs9xn7FdaK5fLsJq32ujANau2Z5iHRTRrE0fiWB/J5X8zj/+cXVCgBFJZghdsObOXQQ
	 TDYAxXT5JhzwIuQjm7cJ/6H6bvTr7VtYnvuy6OkQae4HtQkQh7yr4OpmXQapa04Vkhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Qg5g751nEcppyBkFhtm0DZixYxY+goht5cl4ItREgzw=;
	b=SXbCFJlm97WiA2AjD4Nf0CEVH/5vLRAYuYT/hCWjL6fzpJntZjZiHh2yI12raJ0QsKmf
	 2/G9MDMf1tCTO4xHriKRStB+V+V9trQN0+15eNjJESn3LTQXl3OG1TPZByYgxGNopEuKp
	 hcCfS59Jz6HoDUKU1d1CsCl6xgLRdg5sWc1FbUpsj5HBxcKAG6sqZeUSq5I9Py+5sZOXh
	 SJUAO5ApwBFlifizVoKVVxURDqLrRYlOTCTq6RycfYmCBBJs5XQ/Kg3SxYYYNM/ESDDa/
	 NWMDCiEJUBXtGD/l/IfNuiRHcC+IUNXCifXN/WixVWAj7xRTCvYCdW7MSu1vKbvjZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UQhp0wRO;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A98606A339
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 13:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A98606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UQhp0wRO
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1488390f8f.2
        for <printk@lists.linux.dev>; Wed, 16 Dec 2026 05:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797428309; x=1798033109; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qg5g751nEcppyBkFhtm0DZixYxY+goht5cl4ItREgzw=;
        b=UQhp0wROh7dAx/SoP4YuP6SPQKidF2mbnZZpEXoGXFQRDqvqnBOVgBTPbj6UrZ8flw
         B3CjBTaeoPmSyzGgTUslQ8cv8M6svlLbqwhvswCAUyF8JVFI5OH5EvvC3pHeygUaTBDz
         x7Jf7aQGhNstV8VrJXFKpkWH+ETjM2oMuzvZdMBY36YGVSNwZYQh5vaehJyoHg9Ofkp4
         28aIHsrW9CFz48GXpP6Fr/dwDwYtcU1sggkLeKH3tNMjxjPQIqd21uct64XXmXSkhmvU
         Pv79sSd+SXVZBMATBH/Iw8w1brK71Oesuy4YDZUBm7Avqugrp627dZFgGOXy7y3IV+rC
         GM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428309; x=1798033109;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qg5g751nEcppyBkFhtm0DZixYxY+goht5cl4ItREgzw=;
        b=ZT1pVm7464OkgFEvjJbcgozSwCncfJ7Y1cqaWRZ+KIPdrcPDsbGmOJhU1b7GErb1bD
         q6o/Xb+B/HhmV5peS66WsV3PE8qr6BDUNVtpNvQqdskn1UJQuOkr1239e7nE9BCjKD61
         CMHh69u9+JyNu+KXdfTFzmj/4YH5J0psj8Gsc42BNyOXOKV3Xp6Jsr6E5T4lc9fndIHn
         9i8PwR32c0o68AYfv2xprNJbv5WlKXvyglfF7fSS1iTdb4KMPhhATuLxulMSLnCUmCfA
         JQ5vMhck2PkAFNLpQq8gH7OAjvOuJCajFZgxOl8w5eIuH3X6bQe8dHKNHscNzHDVezNN
         f1yQ==
X-Forwarded-Encrypted: i=1; AL+hErF2EDD9zDyqtwnI5riATvedXse4FZS9F+Ivjea5xxq2jWedupY3wjwma62qDgPmfLSdmGaNBrc=@lists.linux.dev
X-Gm-Message-State: AB4q+uF3MTs2PuwMx7N4y0A+loIfFnPJbHF5GTpGYNUb3LGQt0LlG/oN
	HuXGqQnQJkrd5B3T4Kc0penoLc93bbNiRhr+OxYIZIKSQrRphgQ/ZbinjuXVsNsn/84=
X-Gm-Gg: AZFdTZf1Tr9KNRAxiNN8k+4tfL5jVBjRbraYPye3bEB61n+C57330fxzrGMMhlbJbgA
	UstSFCfOo4O8nemm+L7QSVHZEbanl+Ihnp4sRnL7St5pe3S7zpSYiozPd+BafCjz/qEgQf2hk97
	GJdCWNRQSYpc+GlT4+vg1hzKSpWstiEtsADhkdyKyGREyAm//EoWAEaH26tXlcwltz4VkuJeaX6
	VwDg0TrKHPvqXc13Zdbhev9Q9L0v/uOW0abb6vKrePVZakHHuvLaNoS/GDNy/fUPN8VHYmHdTe2
	wN9VTnk2CTB702HGfzUOljlBHs9xFJn5O8nD0Db6doY6ywG0TxUIpIsTrB+yEwgI5VLdyMfXpKl
	kd80WZI3Wc4D09Ickz/hYn6zBXACoaRi0QUSSAGmSbpD20w0aNNMcAeaMx1T6KuJ1I2PMrErS7y
	RrK0Rjgtnp5qplSGaRsoEL29VX0/vMJ4QMrHqUTedrSuUOvdFU9D7yx8zfgY8ynI3SyL86SGC+f
	KHbQm75I9VC+dUX3ICt8Hi/v2j2gaxvusNPdGioBVcSAJKoNQgD3ZGBG1MbgZK1s8TOVuy4fX+B
	7RzHTTDSCFYPrEZPoHT8RZYtEfpAoK7bshHgJrzVGkFSVdyRjPEU
X-Received: by 2002:a05:6000:2285:b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4ea7f94d287mr3899716f8f.25.1797428309273;
        Wed, 16 Dec 2026 05:38:29 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm6285933f8f.7.2026.12.16.05.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:29 -0800 (PST)
Date: Wed, 16 Dec 2026 14:38:26 +0100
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
Subject: Re: [PATCH v9 07/18] printk: Iterate registered consoles for delay
 suppression decisions
Message-ID: <ayKUUv1gra5to67I@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1d31d23ffb33cc05170d84dcc2d688233f86b2d4.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253301@kernel.org>
 <axtvsVLQbXgNWUZW@chrisdown.name>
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
In-Reply-To: <axtvsVLQbXgNWUZW@chrisdown.name>

On Thu 2026-12-10 22:36:17, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Should this loop skip unusable consoles with console_srcu_read_flags() and
> >console_is_usable()?
> 
> Without this series printk_delay() doesn't look at the consoles at all, so
> a message is already delayed with console=null or while every console is
> suspended. This patch only stops delaying a message which every console's
> loglevel filters out.

Fair enough. This is a pre-existing issue and might be fixed separately.

> I'd like to keep it to that. The plan is to move the delay into the
> console flush paths [0], where it only happens for a console which is
> about to print the record, and that takes care of this case as well.
> 
> [0]: https://lore.kernel.org/r/aTw-nkRkuzQbFiLm@pathway

This sounds like the best solution. Note that we might still need
to add some special handling for ttynull. But it is only nice to have.

Best Regards,
Petr
