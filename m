Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954778;
	b=qDRgSJQIexgIFr4kuuPpa9kybKffxEowzFmRFcuAJtI5ywQdfCMcQcXY/gho9IXwt3t+
	 Fb6ol8os5YSL7MJWpBHMPmf28DUe23TJtYmgtJ4EdTF/6BrFkSeGKa90J6ti9Iabd5qYK
	 /u4V2mYYrprEoz0PV2CqIj3YycmiN22HYyr6WeJE0F6CtHUyJfQJAd8LDW/gmkc50OT5u
	 N3bQ0gtyqVder2Flnk5bS/JDq8yvDU5B6soaqKtRa1+R+viD2v5h1OeBtYoOgEWWxeQp5
	 xZ/SN1idrt+mtgfY/t3kmCJrWtT/aqPQ9Z+rUIXRgP+VlawJq3fIHP8pHpeyhv8F8hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BBQnVK2yeu4OhNZn5+6WL4h/2lNvIftJ2LZ9OM3lfRk=;
	b=HzU3OGAQzZ9D8m1dfYTqbdXcdnoaEe9jsJNU+iq1FINAMm6VbcBdJyhQAEPOu0Pq+Gj8
	 5gECLQRkBfafCHFMydzHWH1j4rLO0o/PSuYvGs6JWmYdGHPXNPq6f/ZJk3uXfneMyApJO
	 MLpRYgSudEnEDBwGkC/13hTBqkT15TRXEgohvdZkb6zTCRlB2BSsw0QYXIAcwRsn4/J9r
	 xzijR+hC/zThrZ8TNmNMR+QxQnf142xkvr6KXf9YdB5mlQDZ6Q2FV6tv3hbbS7JuwNhTs
	 +hT6sUlOB4NoI1RP1RLfqoDlG4qWn/uyemN//Fw6kpta9+UemCIe6Wy5Bzu/5xJNYgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Kv26Sr5n;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8123A606A31A
	for <printk@lists.linux.dev>; Tue, 22 Dec 2026 15:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8123A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Kv26Sr5n
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso666828f8f.3
        for <printk@lists.linux.dev>; Tue, 22 Dec 2026 07:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797954777; x=1798559577; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBQnVK2yeu4OhNZn5+6WL4h/2lNvIftJ2LZ9OM3lfRk=;
        b=Kv26Sr5ngfaQCieXFwLhI23O1u90Dy9ZPzB/KoHiKw2zRJvwXHXVni2ItFDdpYtf0L
         Y8+8Q//Bopd3zhiRTl1NydVBY25zJouEWSwcE2RkTJfVSORFHxHP/NAX65dW48SHOaR5
         gSzdZOO1yd4Qi3Pbv5au6ZhqA53WWB+gex36beDWL9PtYTvXe+ihysIYiK4fJBAQJgyJ
         LyZOMNphZAsc/zsPKO2lxKt0DkrIomweVkU4QDyum6QHvp4V9qDjTFIrSpYS2fEgzRya
         i03tadf9OIUbucQOpwebawMx7vEucVaUW1YKDeRD51PbT15l890Q13Ls+VFhrLRRmtYz
         Y/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954777; x=1798559577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBQnVK2yeu4OhNZn5+6WL4h/2lNvIftJ2LZ9OM3lfRk=;
        b=cqHKuwe2YfU765uUkbQ1mc6hh8o5KT+iKAeM4gIZbC5GMR7+n5Yr6X7rjuTJmdxYQG
         ZrJCcQKb4Fx8+pHKtCUZeXMuS9hPJefaNeh+ZgqRKaaq1yrPYUqFfet9k12KK7muhLah
         Lc6dBnqPD2WYF6AjU+tvA40yF4D2RdVunQW6tdBzUQdvgFQoMWBzkwYCWdBYTzc62+XI
         1qZhUgCis1gRjWLxhj7e3YQUi5t44jb55Grfobx47N45BUO+RItMnDnxZgQHjVnEHM8S
         UK9RxdG73nztTub1tOXTqx1L0Q6gCorZ076PkycR//unojtkjN5mA1eQtxyVh2BhRZ8d
         +Ehw==
X-Forwarded-Encrypted: i=1; AL+hErEzcVJMN8MvytqeWlmv8WS7h2doJvB2dJWDbR+WnSaUVzbGxbuhSyXmKrv9CmptBgIFHHYA6Lk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGB0LlAjIOiojUHZp7egeonDSq0CON8DSXbpJ3VrJy+aGf56dSi
	zyFCmFzHtXN5NOIYqgxnhABbdBVPPq4ZNiU+smotJoi7meokhRovHEGY/FjNRqlerpU=
X-Gm-Gg: AZFdTZcedAPraiYYb0RYbN0ixR6Yn7t3KAdHfq5BjYWAaGaNGn48PCK2IjzX3hBKhaK
	sqhZCEpnvmsDO+MNgwQ0/E9lcHlxvVz9Wc2PRFf65b6lRXpXaDv1vmKe0kFpBf6dqQntxhU4lU2
	tBr0wok/jQ89Zm+p0q/0UX6HR6rtiEbbqhL9zoD6QP2EDyv/PsEX4l0BkUOUbQ9WEmIRj/+K7SX
	WFElbZkvZXsejQV0LHVY54i9Ydl1K4V042H/5mc8pz1J3mPni3Xsr0fkLZOTZZDFvyE7X8QV8Vg
	qefzhkNvUqZl6xz81uhLVkz+VfCAnqECMB9n7FCaaOOhbA2sryv1qn7jNf6p28M5tje3s8EJthI
	7fIwkt5s2OCRZf9ef5AJpMU6FGmT2wf7Mag1axOL1OHb9tebKXZ/aeV6QTMLUP+RCD9mSWDwJvR
	KzcBOJ5CqXsUW/C2D/uAVhjlQXOMnRYzm+12iqW81pkARxjzDmsB5yGU5KsTinYFtomUoFaOePL
	13bn4IW4SbSMbu+KCOJgafq/JsK91yYga1F23irBsT153oaVgALpaMnASmir4j9t1ccED3o22Aa
	BHiqeH0RSThx23ZMMHADmB1K43u22kigH9NtK2Ga9VIKXXCJn44e
X-Received: by 2002:a05:6000:144e:b0:4ed:5c81:d933 with SMTP id ffacd0b85a97d-4f00e1d94ddmr4659881f8f.55.1797954776972;
        Tue, 22 Dec 2026 07:52:56 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20711777f8f.5.2026.12.22.07.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:52:56 -0800 (PST)
Date: Tue, 22 Dec 2026 16:52:54 +0100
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
Subject: Re: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
Message-ID: <ayqc1uMoaM4q9TId@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253279@kernel.org>
 <axtvtjQxUHF5bwpK@chrisdown.name>
 <ayFoZJioar4n1xwr@pathway.suse.cz>
 <aylCyfD39I62IK-J@chrisdown.name>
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
In-Reply-To: <aylCyfD39I62IK-J@chrisdown.name>

On Mon 2026-12-21 15:16:25, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >It should remove the need of adding saved_ignore_per_console_loglevel_forced.
> >
> >So, it should simplify the entire logic here and hopefully remove
> >most or even all the above mentioned problems.
> 
> Oh that's a good idea, I'll do that in v10 instead of keeping the saved
> state.
> 
> One thing I ran into in testing too is that systemd-shutdown reads the
> first field of kernel.printk, and writes a higher loglevel to it when
> that's too low for its own messages. So that probably needs some
> consideration.

Good to know! Hmm, I am not sure what systemd people would want to do
in this case. They might want to force the hight loglevel everywhere.
Or they might also want to keep the slow serial consoles limited.

I would let them decide. They will see the warning about that
kernel.printk is obsoleted by the new sysfs interface. I hope that
they will start using the new interface when available. They
could set ignore_per_console_loglevel during systemd-shutdown.
Or they might update per-console loglevels by some clever rules.

Best Regards,
Petr
