Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866181;
	b=mKTd1/u36qXREh9q8/9O5lYyKTAg/reaVwRMknuqKuWU0ms3R22aWkIDidx+ztd91Z/v
	 /dlp+0fNyzG+VqRDxeoPKiU66HJqa8Aq03bvbxiSjj2l0HTmicn3AwOePLeMssJV2Hz0W
	 I+v/bkSWBNWGVh20TzaZioGACpX30dXmgP861XNQ38qeyE0mVs5GG+fdwZQZTPhcIqGVN
	 NfiG8JRBcX2RJMhMyDjlBPQL7FXyCKsimlEG1QlOriQesuCWeLVKEc18UleF8D7rvIrnt
	 LBvlLoDkQ1xBw5Pi2XHywb0RlZHsyrapaEsPUv5JiDne78yfeaUd64Mkctfbzj0FaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=SMfXy3fDBey6mfO3uVDsj4wwaXZ8oR5bKNeakp6iJFs=;
	b=ASK97n/x/7VBQjbAt8uhxUw73Y3Uhyt2X0p4NQrXgdTePL3ieDJk2Eet+mFc4wIWXr3s
	 DETLJtSN6C6u60twWgWetgyQDvz54bCucDgG5GM+4Z6DPVYfgzF3V6mFqwesSCHcpgaWy
	 Uh4uBoj12qpOe8DKjt+EazOV81jKdIdOP+cRSUUBbpcj1JdHBw4jIwfyAj9mqu/mTamqZ
	 t40GjZKUNLhUHAqM/DRacZn3oMPdtGlpfFhTjW12MzBbA5CJaPQyVCpvVO5KvLSxPq2aM
	 xnkOoS8jRxDow48+4O/CPGqXwNVTlpacIBn/3LrLozcEdTRvQox3n+1ZRiF+pEMziQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d0coWcGa;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AA0606A31A
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d0coWcGa
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so6412275e9.2
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866179; x=1798470979; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SMfXy3fDBey6mfO3uVDsj4wwaXZ8oR5bKNeakp6iJFs=;
        b=d0coWcGamO7B3DqIaLz8tEwHKARp07Jn8MD/wWaIOUZESuzEo9E/BOen0jJxp7gEhC
         uJHM/PrCfEYH1xBchvUUXNesujw6YHDP+Ea928+i78bHozzuWpftrRvbrN77rR26UkpP
         2QNbDkzT67xt9ZP9Cf8z8tXZ7qFsFMQoLquaQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866179; x=1798470979;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SMfXy3fDBey6mfO3uVDsj4wwaXZ8oR5bKNeakp6iJFs=;
        b=ja31+c6nheuf7BHCaNtra4WfVm8dwqiCsPnEVxi+MRlKVo3e+7TBk4nWqyMxaMU/3p
         xB+rmWGomVgZWEvYJBLfT1hmiI267HiuIGUYd/QIrdsJVFQoSj/8w90gYJZUz3ORAXjf
         AmJkI7fsXkOl9UePpDtNpx/EpMH1lPlsCRn6YDQaArl48m/D18/Or8Q1tWWkyfWO65dC
         ElzTWOcS/am0Vea48A5G+1044QIiweuzavanQxLppGIQ6DbmYXNXE2flcEyfrdknTP5M
         fPKt712FIK+xnXKAF6y+GXNR1dQMJKzm8dT8VjyGizBbHa5m8QRNbcgxWHP9a6Ge5WRg
         /PNw==
X-Forwarded-Encrypted: i=1; AL+hErFv9m2RySm/0CzZ5d7GdQaMSCcZHD5B6bhzZ9BUBhDCGsjfNpr3Qy7m6u/3xQcire/RxdF5OgI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGInJTwCoNjZClbTbzPhlmDEGRhnAD0CUyMPXaeZ3OoKnhBX30d
	LSK06YWjEnzpSVCAy2sLkCWAc43qksqbPGFhWpLKBXniQHbuyY0sLwlVv08JE9T59nw=
X-Gm-Gg: AZFdTZfQI8I3QgWKr34fGVC85rsd+8PxVL4H2E2L9XO7I4K5p+XFkDCztCUaz0x7Pau
	20xNt0tqYb8qIzB9cSVGZi/HXciS0hcAIEhsdVhbRLKmyaKDCAtVOHyuEQgBecQap/rURHl8fDQ
	ojxrkXmK+FqTB1zCt9/7/8Ez8z2aE5Z0n+2PeDSYOvp7DNenfegDVFd0jwDE8GatQuGCc8iV1OG
	Vm7Qj6bj9sCSvpI+545TX/FC6+RYNwEMbjpuvhe1XOWnDdmoY1ZlAm7G3bIBFihgOVtDmnPGEqY
	/sNkaxJtqpPgnm+8Xax9r+h0KIDKhw7ePoBpVhzdrWRGucvdoq6gISsnWlNET9Ry4gQDfcIV+Jm
	iP5a3SVIOVrMvrjetJ3Xls7VIbuCtM+eKOZOza1PbPUgE8Ne0BKkjVwCt2Qg+2ghPoTkzdBvPvh
	jxjQrRyVzhQi+Xtd7cthoX2S1rxvSmBV9CcuwTXIJuh9UcoCONHQCHiske3JmZ3XaHnMtU6epjJ
	vPKZIDwh1N9Uy73IEy/nOXvnw9mHNQENlcv/G7oHtfQsrP3GAajA96+bR29qvSdd+IkaGmHWYe0
	EjHjnLsWxw8sjTbimFVUnDZmP3o33w2BA1de2oTpwvTPRPFsDHezZpMl8RlzLk9xnmrfjwXDpQ4
	NOpbC8hc2bsO0rUn++0EY89E+TbZed/hbOB4Bwlql260R43+6x+tJmHHcQA0+lOXzewhMKUggF3
	x0FGrX3m/9bXP4YTBJDny9CvmGQDNcrOehu95Mipf0TFshVkKekFe9mJz1W78yhPd+O41/99FOK
	ut1NIDUCg==
X-Received: by 2002:a05:600c:c096:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdb4afd3c8mr98334745e9.0.1797866178995;
        Mon, 21 Dec 2026 07:16:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm18346394f8f.57.2026.12.21.07.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:17 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:15 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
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
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
Message-ID: <aylCv8hWcAWACSqL@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253281@kernel.org>
 <axtvr25gWQdwHibM@chrisdown.name>
 <ax_-0yFytjSOwPhQ@pathway.suse.cz>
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
In-Reply-To: <ax_-0yFytjSOwPhQ@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>I personally prefer the 2nd solution. I would call the flag
>"LOG_IGNORE_CON". I think that we could set it automatically:

Ok, I'll do that in v10 instead, as its own patch before this one.

As an aside I think it's needed without this series as well. With LOGGING
set on printk/for-next, everything kdb prints shows up a second time on
ttyS0, since an nbcon console only gets to the record once console_loglevel
has been put back.

>+	/* kdb writes the messages to a console directly. */
>+	if (kdb_printf_cpu >= 0)
>+		flags |= LOG_IGNORE_CON;

I'll use kdb_printf_on_this_cpu() here, so that a record stored by another
CPU in the meantime isn't kept off the consoles as well.

The flag also needs to win over LOG_FORCE_CON, because the sysrq header
line which kdb's sr command stores ends up with both. So I'll move the
LOG_FORCE_CON check into suppress_message_printing() next to it.

One other thing thing to be aware of I think is netconsole. Today it prints
the stored copy once console_loglevel has been put back, so with the flag
it gets none of kdb's output. I think that's what setting console_loglevel
there was meant to do anyway, but please tell me if you'd rather it kept
the copy.

(Also in terms of future work vkdb_printf() then doesn't need to touch
console_loglevel for this any more, but I'd leave that for a separate patch
series, lord knows this one has been through enough!)

Thanks!

Chris
