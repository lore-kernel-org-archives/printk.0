Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866198;
	b=Rjq6/BcgsX3Tes8Is7BYhuOHcVk6/NsTm9moAM870MmRUJ02DBrGKcTx1A3kYvGn941t
	 rgbN6tKHzA1dePhohUtnaknNwObVUMzx5llS82enwxx222DtGenbjxQ1PbMP4AvVKjeNT
	 SPdv/tngJqHE8CoWozh96OjLRZYvoqcQ9C0iz5vo4EhXzb2PEaj/KKYsrm3qA2cdww+cv
	 28QHknN+kkmYJbN0mnBAMWCKHSkuisMIhx7nyAQuhgAaRSs3vBtp3G7JNqJFEIki4cSyE
	 IhGC1UawvGHSsn7y+hjg5tCLxGkiNdgBkKORS/HXy/RSELltemdfyUSeblYGzqmMHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6ayv4rP+QKNY/TbvmB1j46W9ETi5gZvUrkpvTjFIZks=;
	b=GGv+6coJYXoSn2925uT2AhXO4q8UJA9v3aTuEnt5327KLhzBVOAfwWbhXdJj6xKs4VAh
	 nnccl8MWJTMquhHlJy604L/tPMouDdFHqPmQA2GuAGWYgYXhtbx/4bzi6RbKsh5TYUpmd
	 rLfBF/JlI2cw3jGOGdY/zNE07MK58+kse3jvt+SuNHCQRCa3fTvm4lsVeq+Gmw8T01Rmo
	 jX8QssBTiltccPpZ8DkY/7GsqjTacnkhRAWMVQJRq74p8kPiTuz7Voc+IdScLyNWqGTLM
	 gI333q07ZyHmiauaXAnj4LoLCQpen947sqyzlPLLC3QlBuRnZ1D7iaqahFD3v8uYzgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MxrK3krF;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251ED606A33C
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251ED606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MxrK3krF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso37667375e9.0
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866196; x=1798470996; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6ayv4rP+QKNY/TbvmB1j46W9ETi5gZvUrkpvTjFIZks=;
        b=MxrK3krFz0TRxF2p2egkX5YrKN5K71AyONNvHRpsCLOmycvxiJZ6UER4CN8uHqzw+C
         Rrt7rJLi75IRrp/5vRZAPobw9hGAv2J1EeAjjCqY7U3CrGwDiTaYuBnBte/d6F5wj8lb
         Emf+LIi2JEw2+25Pnwy2CXxm2ViVFBHZw6dWc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866196; x=1798470996;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ayv4rP+QKNY/TbvmB1j46W9ETi5gZvUrkpvTjFIZks=;
        b=0Prgf35FrZrEqCrACVNlCpI5dyFgWgWqXPaanpkwL1dt7otTLplNsLTjiwPmpGzE25
         PBwuDz0oFx/GL8Il+jipxicgnqkdGHduzQupGBd7dWQaIjNBerEAUw4F4OfVrwmax9uV
         2ohwKSDCWsarqfEb7PAMZB8moIweBDwk3lZAw8bD4TjplDZjpL7RXQJTV6v+ZgkLnyj6
         +WgdZZjl3UNQuytES4i7V7SnCu96i9B8V0OZRCFEQXUMtyvfPFgppOqyNBP+41KVm1U3
         6Ih7ISRHOms187pC+YsvJB5wssltfuSH0Mh7bMBX6XvCG5++p5qpHuP6tOu0FtQl99GS
         YwPg==
X-Forwarded-Encrypted: i=1; AL+hErF4VkGIqF6J5iscybYnQt3ryNjjd0wbpfs8INJOrptpVY34LxBHRePQa+fXOtTNVKkjam/u1eE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFr0qFZcvzyDHDwA4CJ4i9PtrHLQrVs/3pjVh1IYr0QDnifDjkS
	f7Amjd05syi8CH89QncD3lmZCgw+ZKUTSpdMayytgFDMLG6DD+q3tyGQLXAiueA3TUY=
X-Gm-Gg: AZFdTZdYhsn/hRQPNx9a378GQmhA106F51RfjjCPr7wqaEaa2Vr1La4aC0LCjK7gsDs
	XvspX6dfcmpxd9A7Vi5jlEbh60dfQO5Rx24hF1FPXSynqi2MkFYlUgDDOL4M8NfVZSiC8haeUmb
	PafSK0higtyHRQuyT2SRz3NL050Za6bDCn5AchE0DPeE/PBfo1GT7R2IXHhUReLrq1rt2gzaDB5
	6GIXeYgEdf/vvaLBDZhcjDII02/Lkx063/Sy4iN4tgbB/Nstwd0AlMXcPyMMZxJrfgwMrJ1pkgZ
	1nQifymzTzFcPiCpChIZIKS9XNZz4sfLBl3AvHrgJB2uZ/V2Q9NF9BqS4zy9hvJlX0LaW1/5LLy
	910qVj81oHRGDtftZwAQNFTyCLU/VFLswCcJ27zVtjzUtnqs8z7NtcMNrzRQ9cHhniVD+j/NxVu
	fsKRuvtuwTpRa7LeDOy4z0bkt1BY+cltkluJUTbjm2IfjO5LGhAHl7XJJzJC3k9CfaKRI92wDXH
	GyrODIa1eTkwjJa6lQnS49lAAWeY/aPLxf8MHB+TCBZQELaCeFvhDq9uuRTtgN855tGwrrwd9bt
	othTPgfGNOgoFwKKWWDcfb7N/JZvPYOEWvD5TqeyzWZSPqQdEY5ja9x6OwtVUHDhQdNSeh44OOT
	BlKMzf9v/9tK802vMcPPAiNRlQ8kCg6nBFIIKI6K8NQ8SP+GkQVCCxp979I/uN9OdIJyLglZgYq
	2AwI+/8hyKEwQABJoyqwQoNKYFeRKl7f9ixa816+DPWiHzlwU2IQw0Wc9PuGDbMp5J09RN3iVNj
	sWT/M6m1Q==
X-Received: by 2002:a05:600c:37c9:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdb2568c02mr112274785e9.25.1797866196565;
        Mon, 21 Dec 2026 07:16:36 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm229514965e9.0.2026.12.21.07.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:36 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:33 +0000
From: Chris Down <chris@chrisdown.name>
To: David Laight <david.laight.linux@gmail.com>
Cc: Petr Mladek <pmladek@suse.com>, sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <aylC0c48vlCV8iHe@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
 <axtvvtUrDj1iA3eX@chrisdown.name>
 <ayKNH7ysjjCKWmzb@pathway.suse.cz>
 <20261216163448.523dacd7@pumpkin>
 <ayP0iyF0WFnGkmYj@pathway.suse.cz>
 <20261217223210.35aeaa5e@pumpkin>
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
In-Reply-To: <20261217223210.35aeaa5e@pumpkin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

David Laight writes:
>Having a wrapper function that actually validates the numbers and,
>at least initially, only generates a messages if anything other than
>the first value is changed might be more sensible.

Hmm, I'd rather not start validating kernel.printk now, since a script
which writes values out of range today would start to fail (people do write
things like "0 0 0 0" to it).
