Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960177;
	b=NcFVs8g0FnNaAQFlc/NwaWrfbliddzQR9/jigcOW3Amss/ngo3KKTM77HLdJdGjBHQag
	 in04NrBGswbUWGJsPpujtlzMq7y/Dpe58dv2haQlL56qMH/wdJT5Fd/aYiHOh0hv3GzoJ
	 haZ672VZPI+QVTSrf+VjeAp74boTL5C+m6ZPbAY6Q30/Osaow22KVsY/k0r6oz3oDYJnL
	 lJa84tqKw0LdpUYuLIQrpLorDcJm7Yyyo096U3p3TIbqQoS7Auf6j3TQifyeAV4Ec8Lxj
	 5hHKu84yrjRvjrcfnJyveIJQtaXCFbLF1B/CBZ0xKwbUTTSmfIReGPMLEQi+nzF3bsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=9q0s+5fX7yLrgqY+ldm5+bjLtqU05NPpQCMvfDvvpE8=;
	b=EQ/9Tl5mOYPShl03nXcvmHbprzcx1mGt0cjlhPJk9WgzbzwqxrDEkb6l2cPFRF1DjpmH
	 tZc/2e0dC4aLA8sxgMD1s9nPNuqI2M32z2WKbDKkHGXB0bqRmfWx9dnt+3hR8m+tAa/CQ
	 Pm+X4ZCkNalTB6SjMOTPppMGkt64SyKPMJC9C3fsGRA7oxgMvHuCRX4RiuB+qX705jDE0
	 aJn6f0e7DY2w0PFK+nDRRVOterO2r/6rtF1dduj6YOl7HrdVm5LWgxQWetWN3dqQR2eEe
	 JVyOn6mhNODtpC6vlFxNLeaMTxOZOwSQEE/FN8LbSlGcekCtRCpwXUpjhs9bcFGdq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="u17H+/Yp";
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E0B606A329
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E0B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=u17H+/Yp
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67df3b1ca06so482160d50.2
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960176; x=1797564976; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9q0s+5fX7yLrgqY+ldm5+bjLtqU05NPpQCMvfDvvpE8=;
        b=u17H+/YppzfpqUtdHrQvylf41KeNMTUUIS4VjMtSBzHpEEdYuf12K4QlAFizbopXgh
         i5Vo5+xzsvG1J4jNnStgJpkEoxc9DhS3Ze0aNRggL4s9sB0oFVlHNZ4uGnvixQfrvWI8
         34TGBJ4sgAqsHTuWIVobB3v1YFHWT0l2Bw1Rk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960176; x=1797564976;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9q0s+5fX7yLrgqY+ldm5+bjLtqU05NPpQCMvfDvvpE8=;
        b=BCH/q3OWYQKNrRdGDoFYkBq3s4WPcScOZkHTXw7FlQhhVdvqiA5K9x1ay6uQDI4yl+
         ePbwfGF4EOE1MKEPoiw2Ppznw2NGonjIVi4xvSPxhnR9g1k1AJQgtn2c3IVbn3Vzfdvr
         LL6hZ0q6ZpGcWtHbF83sN8KvjB8K/7NyQd+Z4trByb7Wduh4LT30d+6oCrzQZvNpeSyF
         Fh11t937hZVbC8x6eXA7Z5aqlwMTNZq7+B2Detd+Kgjo1NeuNyP6JhIxvhrDPMTVyR8e
         29Zm/Pq827yUaiCT4HWk5mWoDs4Jd4b0p64TdPopoHg4W4+oiqtEw5mOz8evxaiSVfC4
         WOwQ==
X-Forwarded-Encrypted: i=1; AL+hErFGDom9wopGJcldiZD1ubper351K4B4zQOsJZpRg2VWB9TkDp/59MFIPbQwjiEbFfLzWFTnD9g=@lists.linux.dev
X-Gm-Message-State: APuU4Z+NtjSQYpfgaOjqYwoM0Xzc3lU+NDVsNFeA1sNVt2mTlQaYzapB
	S3+ncnPUDfjXDZK3kFAgMlZT5g1HWlTILLRaXZGWEzMLgGARfhbO8J70Fd2ya5G2uik=
X-Gm-Gg: AZFdTZdl0OxnsX9FWTb0+TozdbnWDCeu2DlwLvRSv1O4u6IZ7g5+SG/hVEYvtQOVXWW
	DJ+JyUFapvA/aKLh1W52BAmKg2gX+FxN3jTrfUEf7hzWLOKOYccWBdDzk0ChAD3u4kyvHpxCZGT
	04aDWKnY8BAe4/E5DdUeDIDTPqFKWl7Y/2q+VZDWCyWOi1yvf7xoce5NBTMP1ZS7AKlhLPVJG+A
	wl9cMjvxLKJb0Ri2dFwx4MUs4IfDjdCfHKEE8qClWPQh5X7fPM/UAoJi07Zl0bSuYwrIAGGtcf4
	RbBO3Zbc4kWuyaiS9LEFjAdKS3PdGA1BHbECwrx8FP3ZZ6CepkTrJMnBApvC90c83nNiV0Qt9Sg
	TJ+EPGImcfFksX4N8Duamvbhpidztga0HGnWqmADqIP9rxD2dRcXOYHX0DqLmRDN4ukL8T4cKFV
	JA2c8q6+BmQXdTtCEe7hVa+tXsvbcOV0svt4mvDFbsVf/li6U9aEl/nQHWPqG5bAz903hyf1uoS
	PBykEoboGQZ9+a0KXZKYp/hi6MXvQamibPPqhrM8tcG23KvbpicQnqyNm6qqjB18jcJJEqEOCm6
	0xN+TDTkDhHz2PnJ+js4P8OcEjDyh1bK5C1dK9Cxo5kg+jTtHT2ovks/h6JejkvVJUXB6nhDDG6
	I/8yRkzwrGC98SVbtc3AAIgIxqMzmvC69dL3FqsdUhlGZYYbmQ8TUjMjnkZPx9I+eA8P2aEz+j3
	6gfo+P9YOKPbyIyAYTj2yVbgT97Ccs2zupKd6PuH33MMmVn2ZVeqcfAAjcd+VVxTwOTn3GXi5V5
	Cz4YjkT+t4TtafwPiIe
X-Received: by 2002:a05:690e:4384:b0:67d:b1bf:c425 with SMTP id 956f58d0204a3-68050276673mr475370d50.96.1796960176214;
        Thu, 10 Dec 2026 19:36:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b5d0f9sm651257d50.17.2026.12.10.19.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:15 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:13 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 John Ogness <john.ogness@linutronix.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
 Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
In-Reply-To: <sashiko-outbox-253276@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org>
Message-ID: <axtvrdTnNAbibY6V@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Can loading console_loglevel before printk_get_next_message() cause
>console_emit_next_record() and nbcon_emit_next_record() to permanently
>drop messages logged right after raising console_loglevel?

Hmm, yes, I think this is right. Before this patch the loglevel is read
after the record, so a record stored after console_loglevel was raised is
never checked against the old value. Now the printer can load the level,
get preempted or interrupted, and then read a record which was stored
after the level went up. It's a single record on one console and it takes
some bad luck, but it's a regression all the same.

Petr, John, the callers pass the effective loglevel because of the
discussion on v6 [0], so I'd like your view before changing it. As far as
I can see the choices are:

1. Petr's first variant from [0]: pass con->level, and have
   printk_get_next_message() work out the effective loglevel after
   prb_read_valid(), with a special value for devkmsg_read(). Patch 10
   already reads console_loglevel there for the sysrq records.

2. Keep passing the effective loglevel, and accept that a record stored
   while a loglevel changes may be checked against the old one.

I'd go with 1, but please do tell me if you'd rather keep
printk_get_next_message() away from the per-console level.

[0]: https://lore.kernel.org/r/Zz3P_vDLiNNCLCQR@pathway.suse.cz
