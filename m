Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256167;
	b=pc8VeegnBlZSzpuC2Usl2vBxp5WI9zf/6bEYvxGfVkI++izvTuny/tEJbgJR4uyTZAgC
	 yO3xHolaJbD1cJmCdB5gJbIvhoFSfos1myVKZItR3gdWTTi1x/1HPoZdlOG0IeWuEz9wu
	 2oo1mjQEMjiGhqwCp2aBtZXnQXIrQv76HN7vnuTxxftw8kwAwh20AXiXD9TaaYZOtIcA1
	 T2lfJKZnMcvy0TzOomxWthRlxdG+RKoGeKjVSDXGhUR3KkbC8qFrDeMCLi4nKXGyV2tJ2
	 vjzjIyYHA5ZCsPmk/FF4w2GVbEOByrAafRVtte2cy12FIoELudVkpPrBFIh5losyG+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bCLSIf2Z9J+wO16QWM8HNQSZ4nNFg8JxhjC6ddt1k10=;
	b=mUFMWuqyOhmejVJt0ZM80sFw1Z4t9fTUuhK9C12+DOiOdprRZ45yool2MDnM//6DHRne
	 Q0F1GRpRBQDu6XDVi/jtpKsFjgRF4gm4BnAbRWz8qDF2Zpx+xE5eQeGzPbOISZ1Wt7WTM
	 NzLtvtZrkegx9HhnE2hN/IYHozMjWadcZ4iYkoypElOkZWKlg7lk9A8QxbWoq0UNYQhCY
	 uIAGDks3pwPCxG+9gyezTqnUBhb0wZTWI+XYS2+T015/sea/EU0O3dS5sv1mxvNNDzbv5
	 l10GVu/LOllNmaobY/1tXLjAI34JVgDuBfb+1t4H6bUJTFGtQi1Gut5zTvNaKkh1EPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bUyiKrkP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4BF606A31D
	for <printk@lists.linux.dev>; Mon, 14 Dec 2026 13:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bUyiKrkP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa5103so2010052f8f.2
        for <printk@lists.linux.dev>; Mon, 14 Dec 2026 05:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797256165; x=1797860965; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCLSIf2Z9J+wO16QWM8HNQSZ4nNFg8JxhjC6ddt1k10=;
        b=bUyiKrkPTbwxP57PnktBR3idvdAXSm5LmQXzzObSdDegLaCtL2V7oY+XJlaTxCfObb
         FcQb7zcN44A8OGnlTiKIkg8fINyd8LKN1afm7J/vSt7x1y3G+pRhj/hHLbtEBgEgFx9T
         f6cSsFGmPBr1G02acUMne+peH/dkGuBm+JhWuAfJFbcZsp39bOCLeVMNNsVBpHzj0G3J
         zxHwBb+hhZdKFhnwK2UmWh3WL/fiQj5gOGIE5PIhFe0+oE8DK7hx1pjDCu8NhrbTfJMx
         6O7j1wqV9qsxmd3KWNxEEs1BeWDloRT+mJhr35eYgsdAlLYJeEHTt3PGrxIZUqXkrJsx
         T4LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256165; x=1797860965;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCLSIf2Z9J+wO16QWM8HNQSZ4nNFg8JxhjC6ddt1k10=;
        b=EaAeMgtxtoJ35e8bRlNNX0DOhqCN1IUXxoKNBf5D+jc2sxu5HLR1v1I9Uw2fEivUrs
         FHcNvvsanrIBTUS7K2eo+0WxiljAqLHkbxLtgQpnI0uocrKrvSbZPsBHA0PkOAO6DIGd
         bfwxLTullVFNaEtl76E24u4YhwTIAJ9NM57HZSM0XBekk5jXni0YAURw9FvfICD7vk0f
         4F82NJJYihQbq1PoEgrQUF9k/QYbJr096CF42DN5n/RmDLpfkwo7Tl7qn6JUgu9Cdtwn
         x+4vE4UHaT8i1t5xSNQny4PCk7SASmf0ZXQ5loA+1MANxJB2amFUxJFO+5eZNlO7vIe8
         TlfQ==
X-Forwarded-Encrypted: i=1; AL+hErGgbykxZnUjLoYBM0StNmHEgop1HDIlWsDhqKyjOiPV1WSCerzRLELesRxvLCsUTzdMotU0Yfw=@lists.linux.dev
X-Gm-Message-State: APuU4Z9EwzWZ/f3x4SeExfxj/9R9UDUhtMyWrpohFWdoXO2ja4AabHMc
	wzzVr8fwdy8zFevooSi7yujmvRsjLH/MHibhvf08tmX1ebEzCmG6koDRh6U9a1Tj09Q=
X-Gm-Gg: AZFdTZeRJ8bqYPuLrjOXLjcY7mfFVojJ7PYt7GZJohl5Pp0TFxJyCOcCXzCvaRwU6Qd
	oJaojs9TOZYqj5+wveF7SQWoJOTWQ6kEaewmOzVA0TfxMx5XrlYdqs0IFj7rQel5yJBesR6YjdJ
	jcqwfs+RlnY8qeeFa6IXdF01Ii0QYq6auF0jTWAzEon4Lc07e53YwRHgTuRRNf10dZg+834wbBI
	JTj0wOj1rXae/CVkJPk9VuQFeFecH280qDc4+1iKgI8B+6AU/J06s9tCHZsb6uBC3+pQ5E38+QL
	/K219vGy38ghkQ1sk2U6PBgi/+WhfLrzZWHm0eYsSrDeBDZv3ZrqAtSpdyVV5EaxiyiLzCP/BXM
	S4YBY6oyKUB+AmKiPWP6549vLO5s11Oqyvcn103MX0t8I8uMG3Xjp9kGAGK98ua4v5ufk84D8NN
	jxDctt0mSq9kBWXNkcLExXIHsoQt2W1AH7QP5kc18PMc/G30B75ptjddC0NFOeC+wOb7GDoSnhx
	wgIv+M4O3qBwmHmia2eBhgSssZ2ko0Tvt3ZyrVZwBfilq49pV/Mnfz6xNIkA/yo5Zo7W4z1D1MY
	pDc4wy3NOdDDG7vn6ytLOhZ+2G1NfbE=
X-Received: by 2002:a05:600c:8b05:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bd83486424mr44549605e9.34.1797256164971;
        Mon, 14 Dec 2026 05:49:24 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89772439sm167025e9.15.2026.12.14.05.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:49:24 -0800 (PST)
Date: Mon, 14 Dec 2026 14:49:22 +0100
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
Subject: Re: [PATCH v9 05/18] printk: console: Add per-console loglevel
 support to struct console
Message-ID: <ax_z4kRkbNJ86_ta@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <3ad60534ef1d4c0db419ea68fb4ce07a7cbcce74.1796617059.git.chris@chrisdown.name>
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
In-Reply-To: <3ad60534ef1d4c0db419ea68fb4ce07a7cbcce74.1796617059.git.chris@chrisdown.name>

On Sun 2026-12-06 20:25:10, Chris Down wrote:
> The printk subsystem currently uses a single global console_loglevel
> to control which messages are emitted to all consoles. This works well
> when all consoles have similar characteristics, but consoles can have
> vastly different latencies and throughputs.
> 
> For example, writing a message to the serial console can take on the
> order of tens of milliseconds to get the UART to successfully write a
> message. While this is fine for a single, one-off message, this can
> cause significant application-level stalls when the kernel writes large
> amounts of information to the console.
> 
> In preparation for allowing each console to filter messages at its own
> loglevel, this commit adds the basic infrastructure to support that.
> Each struct console now has a level field, and a new
> console_srcu_read_loglevel() helper is added to safely read it under
> SRCU. A level which is not positive means that the console uses the
> global console_loglevel.
> 
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -3954,6 +3954,9 @@ static int try_enable_preferred_console(struct console *newcon,
>  			if (newcon->index < 0)
>  				newcon->index = c->index;
>  
> +			/* TODO: will be configurable in a later patch */
> +			newcon->level = LOGLEVEL_DEFAULT;

Nit: It is strange that newcon->level is initialized only in
     try_enable_preferred_console(() and only when it matched.

     I would personally just remove this hunk from this patch.
     These two lines are later removed anyway.

     It is not a big deal. But if we are going to do v10...

> +
>  			if (_braille_register_console(newcon, c))
>  				return 0;
>  

Best Regards,
Petr
