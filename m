Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960176;
	b=TdjGjw1Xp1+67e1Yut/ZxZn85hRy1wj0UszlvQYneuYsVphEZgJX8OohTXTr4pl0aIX7
	 HitC/6W4jbXVVB15ZgvBfT1Cn6lluvYlXP/K+CI/IWFpXGMVh4vDfXhjCaMdyxYJzEwF5
	 1YoUgvS1LVNuclzV5IaVKSkPeP87ilo0gSN4uwRi22+nys0Lzqpo689BiTBN9b5Bp1R/k
	 ZNkmAne6QMpewaeZeCaQotO7UGBXznHKHb1Sme4bfKStoo8HN3bqNxA0v+DlGYoF6LNYA
	 bmtriZcg8vlKa6QP+h2ZZ8KH3tAVovHykAK/N88xmQJHpmzeIajui22Rek6wUleWXUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Muu9Qvubrtk5sqzlIZ1TlRKWPAVdmUc/defS0yxAJME=;
	b=v/dJGuhktz0nmyf3Dvfbzu7aDLwGjUkijsrKkgLkkTJbFsWL409o9avQGM1ECXuyEgvo
	 JTxHPdEAZVBf2ZBej+eqLDX/A15Smkwg2kmxOekE5/Dd0ZuW+zQV6nxKHSLELWwZu0Enl
	 FATtszEscB7VTR+CSMEWiaW16WtrBlHPiuEYndmAyxlu811gf8ch44pNUksf8Pz4naT+v
	 PL1W11lHTSLUyqIPOGs49Aks2++DSnz/CAdJI4FoxvOsTmkDs8b7OiJy2kC3eqKmdy89c
	 NAWuqmjE3/AH9DPDESO/Ns88Hw01oMQEL9bowC0ln+RrZDQaq8NpXicg/1H2iPseDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JxH3Dcbu;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08146606A31D
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08146606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JxH3Dcbu
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b51871c5c4so1609497b3.1
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960175; x=1797564975; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Muu9Qvubrtk5sqzlIZ1TlRKWPAVdmUc/defS0yxAJME=;
        b=JxH3DcbuwfGAIkAeQTfMQZI4iYPx/xnY4TgOdgX3RKBCZoTSKl+prrVOtb4YbbjsRg
         D+Da4Zc4RS4CR/f0+nwll1z+zq9PAQIn3pH4yMYU/KwJtN/v++7/Xs2SVvgVhd/3udhA
         iPuIIcxP8mloeeJ7MJQFlhXL4VXH/67yLlGsk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960175; x=1797564975;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Muu9Qvubrtk5sqzlIZ1TlRKWPAVdmUc/defS0yxAJME=;
        b=2dqJzaPEl5X3wU41CUh1YzxP7Mwg6deT4ObNUz0efpk44K9WkAHDq3klPaBjVUj5Sm
         mMBYo02Ckn+rKeZsEwYS05CMOmXv89J8Lyi+ChJ35aqtUYyY212C2WhnW8y5LB6Tnsv0
         wEfe5NvOnF0jLpHebyEVHUfQz/f4ipynveMyjrX733jSQay5zvff4hgoMgiKbKB70I5c
         jVXS3FsiPw9dHldWuz8iHPKIjM6bRQzmU5VdOERabfTfYAz0oUUCLrxb7B/PkVM+xuHX
         9jBC96rrRUBq9ea8yI+JKcRHXSPh0nygetT6ALw13dRXtQamMYuPShKClvK+ktLPU8iW
         bFQg==
X-Forwarded-Encrypted: i=1; AL+hErGgAUWS6GZqRQuU6RL3TPd2wiF8Ay0hRll99H8oNY7TiK9B9IGc+4q/MkwaRNAiq6/F/InVWTI=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ub7FAI0K3I4bOJNbl6VPP2SX9w9onCGZAZT/0NqlQ1R9sy529
	xE6Q3LuffBd5npvtq9eKvJISh6acnj5ihsfJq7DURn09ryJOLd0b7v5T/tvGEeUSiEM=
X-Gm-Gg: AZFdTZe1UujbmmooFcaqPyNV6Ogd1O1CEX4/WfsvXnStXpMUTwBI05wbtNjH4/6qbAl
	2qdYWRPA283RaeP9xklCUmlDTjQDgC6+0D94Dws7T0rR7O+mNKieHINgUvtO35l8xxGN4N6FRmJ
	PGsbp88+kktnqzD2HPKYS+h1ulP3wBng7TqEFL1xIL/llhndOWQRv2Nsv2+41HDjYXyXhirI63f
	d9r+zc+QrlhqZiWreNz1O/HcbP8ujY2UERdRbL6oEToSyL+ZK518BIGpkRCemHl8eoP4cJKs/ex
	/xIUq9Vu476jnKzatu3ssKFBniNRuGr4xaKg9btXPK/y7ocEdR2ElnnG7F1LQh8klewZNJzlzjI
	K2Ft/sjDRx2eZNGTvDi+snefyEMYTKFjPas3aUrtNJWtJmVLhBID5lVM3pEHp1BvriGdQxmaE9g
	PL13JTyaccT15lpro+tlXPrCaiuw5biPNgFdwz5l+HVP6xZW+INO/OI4QRWS9V+4E0EvH7h5tK0
	GvkYNFcKFronQ80FUcTShShjfosysQI0EQ6n84Q5p1/LON/hw+QihYLi4itNmPe8sRTxXiQ8GY9
	14kQSYLRy+VTmrYQ704ViMbyR81+oiB4rYf4I8oCj59wlQe0kzu1zVHo0GIBT6IUVnWHoS2MFc1
	iKe3RoVR43pGv9XLKxxf/cqUSUTGaxpMRKdN3BhCEK+w00kBURYkBIjBxzrXilHRgi9oosob+Z+
	MFX3JiE4VW2Uyt9B0SzLJLedvEcw1KHVddOiV6KnwGD0Gg7RwGECib2p8DtFtsrfQkrHcMnV0aA
	auVv6vNoyHjTIiyizU=
X-Received: by 2002:a05:690e:a44:b0:67a:4920:f660 with SMTP id 956f58d0204a3-680551569edmr193614d50.11.1796960174934;
        Thu, 10 Dec 2026 19:36:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6805082181csm687983d50.1.2026.12.10.19.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:13 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:11 -0500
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
Subject: Re: [PATCH v9 03/18] printk: Prioritise user-specified configuration
 over platform defaults
In-Reply-To: <sashiko-outbox-253285@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253285@kernel.org>
Message-ID: <axtvqwtVUCr2bBxf@chrisdown.name>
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
>Can this overwrite c->options when a braille console entry matches an
>already-added console?

It can, but I don't think skipping the update is the right fix. In
console=brl,ttyS0,57600o8 the options are the serial settings for the port
the braille device is on. When ttyS0 was already added, we drop the brl
part of that entry, because brl_options is only stored for a new entry. So
one gets a normal console on the braille port with or without this patch,
and the patch only changes its baud rate.

Petr's preferred console cleanup makes such an entry update brl_options
[0], and with that the braille console needs the options from the same
entry to come up with the right settings. So I'd rather leave this as it
is and get it right when rebasing onto the cleanup.

[0]: https://lore.kernel.org/r/20261111154816.71103-15-pmladek@suse.com
