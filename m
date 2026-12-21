Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866193;
	b=lZWE3KhmrOFgyKwcQpYWOfyK5JdPIH/7b7GukIL/RG+JhnDSzk58e1EJjIcCDSajWshi
	 rq5soqVWsyZo7An80ztWcybtqxlWQayxC77CJz6Ht7roSM28XZCXdjucorZao6D4Bh80b
	 dGagT1GoXVm65AXrc09+m7VozMfjt/8GRuQSqswbiAZeyzjk2gJz+cIQyqUC5ecdH1rqS
	 2kdIc0q8fOsjqEBx3GhfgdOeZta/15z8ouqH+a63SnNPepq0sCVYZVk7JGzuRsR0u7Nkb
	 fh4q0qTDaMADAGQ0o5h11wZobgh3vjA7ZFBLdLQuUQE9qLd0H3pzPrY6cWkgtFORZIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pXTnFO542j1k3Y13qAGyuCFEWAKHBvOAuRFIpdY3Hko=;
	b=mPBpd/BZNmnm0cvdWG96Dzvv6JelMRHFI+z8uJso82mFOeFhKHOTDNck5z3OrqbJ8KDj
	 OrfYYjUlmZx7YzrMvkOUdphyfk3Ne4EwGjBHTm/Cfi3hj0yrbQV0BkRGbdoqc7Es10WOA
	 9ZPqwC5ogj/+3QzX5VsBrap1XwqCrhk2zZVrOzjOrTOdAgiX5REH2wSySjUoKHH90JOAA
	 IGBF+iHcVSo8i60YDYNuidwNc+eQRSPdX04nM4tNEA6oYcEgEcbhkbKxbHhQsuE71qJqt
	 nHiJRAmSeSF/20QpYRGNjFfolVmGCjL1Pz8JCtNtQk1oiBg9Oiz0RhYkRMM9WXnXpUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iOrkBrHA;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CC5606A31A
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iOrkBrHA
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso11226895e9.1
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866191; x=1798470991; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pXTnFO542j1k3Y13qAGyuCFEWAKHBvOAuRFIpdY3Hko=;
        b=iOrkBrHAbu/WMy9+KmXY/X8k8mqvmFHz6e/BHPd3ltDgkSRGDDefrJwwQYynL2kBoN
         g2JJ9AvoEXi6OohSWIL4u64M9D78dLykJ7iM19BzPsnhxYVmDM8Q34tTUN5EelOgi1Z8
         8x7C+0KYYUnie6y27m42eV37Ob/ha7XxfKoeg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866191; x=1798470991;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXTnFO542j1k3Y13qAGyuCFEWAKHBvOAuRFIpdY3Hko=;
        b=mpV1wDLsxiXRHYMKnDcd5Z8VcjXHBU4iRiOQ1xafyspUH9Qdv0mgc9g3ul9RxxSqgS
         0H/6mi6Z3kWaYIFdmMWaNEXS5HvY74Dt8k+vdKzsLizkeBUkMpUBmdRxcgxV4gw94YoL
         ALTug20VxfG1DmC8x/E9rxQtR8VLhapcWbgY9rsJppD6PEo97UGLq4ehJHFUK+R2I1Qg
         X3sRReZikTqE6WRDbGSRjVGkRt61MdkYhdRFpu+aL7qHR3gJjVFg6IkJormNv71ewSNr
         wImZqE6qb4YHmMX8GXCvztWCBHyzAu+08smq0s5MANJVKqGNO49fP+ik1npenQAx53Wx
         mZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErFPwckvrnq2dex9vsQBw2Ml3LPuJboM3rcTZI4HxPmtvW9hK3w3r+9AUcDxZI+W+5g1D31gqW0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHDcnzGGxsg+F4io0H6hQS/YZqsTxgpNkMj5CPlU3bbov+y0Jkh
	x56PpZH48gfhk2XSSVQheqdau4KGrLNn5Zv6G5lBa1f6WHkwdT/JO9JPl9MtmLS6zbE=
X-Gm-Gg: AZFdTZcWQjNnEQKTfzXy2XoQ2+pxiu5iS8jIe2H9sefuT0BdblrDfI17T5ioOmZYnyC
	4Pz39LXhEns5g4ZKwZulksMEFeJzpVe/DUPLrn5UEkxKhedX3EtK5wmJV4Q3K0Wq0HFBXlDvy3d
	W/JWqMsWHUwqD4iaP93YFY1LfnbOR5o6jigV0U9jfPS3txs/P10CKasvLtlRDMy1G6waGNER5aG
	i+LovYrbOIZhzEQRhandunD6Q3VK+0Qzdv2zNjtUHSfcqnOxeXsJtVrtLhPLqvOErwMDyWalTHT
	etZgxN2KT0n191pa0SBC3q6wEKt1nBJcvqRMSAHyxTcqv2SP4n5Y9zl3O9qm7OKbJ3M2O+OBWtW
	Z8gw4/cFOq0ymqKaaFbU4CteEYMjYluW4ujbQ/igKAtvPUVe+E20Hc/rbuwp4T/M6vWUPSO4kr2
	k4lIesqDYSC3uJ83U71G9HrLMlBwn+RVyKc5kl3uX98Co2cbxHi3nJbL89MhhKgqDoKM6KJSG0N
	BNLLflyY2Wt1/u9tRCNHqV9/OSCmFF7DKO0B2pYf2VkewNC27OzTEwu+kUB2nNGmIOGdC0H9y3K
	mdTYfUAx9/RG5Y4krV5hIJQu0jxOhtGcY1bmTwCgysSj31ikSFuCh/zULh+OEPW4OXBflRNM0kM
	EUu3i4hS/9iyExBUEJsmrQ7FEm1xI456O7Ln/0Llh+NHiglJNLsA6qVHksqoLOwBVtrPby5iwdB
	KCfAC253pZ+k0QxP+Q/ZkEgEICbqIyhglbCdmax0qE1jcem5/GJMYymAOw1tflaDQ/lb3jwSup+
	CRoh8oa5g==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdc114f501mr71691795e9.4.1797866191195;
        Mon, 21 Dec 2026 07:16:31 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm19314445e9.1.2026.12.21.07.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:30 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:28 +0000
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
Subject: Re: [PATCH v9 14/18] printk: Support setting initial console
 loglevel via console= on cmdline
Message-ID: <aylCzM8x7UUrsGvx@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253313@kernel.org>
 <axt0IsJAYH38hv8E@chrisdown.name>
 <ayJvJ51_WsJ769ZF@pathway.suse.cz>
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
In-Reply-To: <ayJvJ51_WsJ769ZF@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Alternatively, we might ignore "earlycon" until anyone is really
>interested into this feature. I hope that "earlycon" is used only
>for debugging problems during boot and nobody uses it in production.
>The per-console loglevel feature is less important here.

Sounds good, I'll do that.

The one part which can't be ignored is the console=uart[8250] alias, since
someone who wants a loglevel for the ttyS console has to put the option in
the string earlycon parses as well. I'll think about this a bit more.

>   My concern is that the "options" buffer, in
>   early_init_dt_scan_chosen_stdout() commes from the DT framework.
>   I am not sure if we are allowed to modify it. I guess that the same
>   entry might later be need also by console= parameter.

The console side has the same problem, which is why the option is only
parsed for consoles given on the command line. So stdout-path can't carry
a loglevel either way for now.

If someone does want it for the boot console later, parsing it in
parse_options() and storing it in struct earlycon_device as you describe
sounds right to me.

Thanks!

Chris
