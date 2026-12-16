Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409450;
	b=bHe3Dq020D9DwwCxXVTM2ePsB+AY+wFFChh8u14nm/GWl1y+zY+wdO0HUR0ZcTCwKSpk
	 HFbT5y0YdfTa91J/UA9hOuA+89ghSXWUdCh8ZxIBV7NebwjBNj66HNZGI0To1z7n7el/H
	 YL7Hsw/1Om5hVLbGbkT4SHACTdO+lQFJHV7tPkPAu5AL5Q51WrVD/s4FEDAQGpM8pPdv7
	 /COqdzB+GGTh2HRJUwC/v+Aoe45AeYiVXQ897PESImNgfMFbxE1QPm9Tyok9HuR+et/Ko
	 Hute5ZhsnW0Y0fo1YeAs06K2lXyRWAZ0W5SC7aXuXxVGVp6EnhXMefmWR3GZhQsTD8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
	b=tO0ERnWYlTAE7rMrdlph50Nc5JhwY4B5Y2pc5yNa6WTTBVfvBm8DHhMzcZYQYQSChIdy
	 LaGuuMcoYx0XHB+mt1f+KYz4QT76t/gU+ArqHECGKo50wh8l0C2fwmUN3OzzAmajUKs8C
	 ELLb0FQ4eqvcWYHGZHQk006iQfpf7JN4gboXNFncobWjIxGaBbd/5mbNZG+KnLOSy2oYg
	 A+N1OrTNDPgiWnMc0B8vpqLLEVpLDcukmFmg4cttpUmWqPUtaFfLYZS+a1reWG9XmeZNn
	 AVjujgFSC6kGSMNqegh8y0siMN8T5GAywyO+Lk3MnG9nEVXstkLhSXQY0x0HBomulXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="djXa/98L";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7551606A320
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 08:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7551606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=djXa/98L
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc28257948so15860315e9.3
        for <printk@lists.linux.dev>; Wed, 16 Dec 2026 00:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797409448; x=1798014248; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=djXa/98L33I2HOpZHqfGJggTh5DYJsF4NQ0iAR1whepAaEa/sGDwCDyU+iSBi78FYT
         06CTyZ9JJqPCEv4xHBCh3rmb/2WGGISHWM5uLCIW6dn6aT7jYOslHsS6wQo2Nfbtx1Qd
         DZDEq7oxdHz/Ipv5etfOPe12aakT81xIl8bEY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409448; x=1798014248;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=lJdwuPW6w7LX3qRv39dbONQsAhHoN4lyG/iul81gbGJ0W9Yd5l2IZaiFBgLFBZFRLC
         ZERfAG1AO5q7u2N8r31eIIlAXIys3VGmlQ2dv41Henttt6s5Bsq+hG++4wPEMIMONEK5
         RNOHONLOzSr9wOXkOCex8W/bkSrt0Q437VIlC1o9eaZkaNUfV20nR5MjyEW18RsoJoC4
         TRnXDzxVfQNPFNk+1jg0s5OEvwSxEk+eeqUlDIVpXVeYFse7ZQXNTPCpHnAfsIvwlfN1
         cPbEQt1rEBsHQf371lVVJO7DyLLKsY0YFMrWbNtrDzaWpGq+UO2qkEHFNg4lOWVY7pml
         TX4Q==
X-Forwarded-Encrypted: i=1; AL+hErHl/GD1fY2F1dyykU/FjmEoHZ+WBRgMd7f1LCD65ebFABZmjFzwIu39i0WLcN7z45cPDMxpCcI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHYR+RRjVqIW/DnkxI9F4rsu0soAE3m9LHiB1mjVf4X765PkyNm
	f0jOB2ENdd76Gvhy8e520iiqkVYcJYGfMkk/PjPPO6ouFLkko+7fI7ty0bKhPITihzw=
X-Gm-Gg: AZFdTZfzHku1IloRELLW59oebQMc/9Ss7r7SfSVOCQ35neOCTW659IVXhG8Mf23+wAi
	qMVhv2hORDS7T/deBV/wvPPXImkkZBJe70S/xsmcXBhA3FqQlZPuriBN0pAlhtgkZDkOMsBXf6i
	a+nknegP3KfWqTSet/+DPTn6iEOMf3BfzDD7LUdmGCnzdhtsk8ulUaMFiC9uGONGTf3hCUxXaDK
	Ip1jUP4njQFXQ6MQF8Ck0uCM8n3waWZ/NdGp/OG9Tx2jE9mMRSV9DFIPRhXXkt+lYgpTpziDQyF
	Rp823//FgHIUQZgyJOtDPZt4IqmCot1g7ejWM5yy+cHYM47f3XiFmROMjzgxeCc/m7XbXenBeyA
	fPvDPjFKd6PKJ0BxPn32X6wnAl/oOEzwmxju7DcDp7Acx0gGNcvTzD3zE7MV7ZjefA9T4hihbHO
	fQR0QKkOPJ3aeZE1pw8KFDp4nDC3x9BTn08LZ8dhH7KK6jmaqKCMoWiysfjqaC4jp/4rsGOLPU7
	JWtd5nL49i+o47MH+KRLpQ9B/UjOHiZ2wreeIb5RXMmnKCD+npqWTqPg+iikRhVGO1XNLwAZ9Ra
	bXnhKZzIIO13iRNDpRHVXWqX3RoeVBB1Q4heLvxSa+3wwEWzsryV4v3NHqzsP38bcnhkNCSmnLQ
	ShnZOuAtbRXH/+tbAxdZJcEJQGCcCuFGmpdPe2wV6qiyyVruY07JHefEOpvf0K1JfNfRRTUXPlc
	NssEjfkTvsOWmuFR0zOEVHXkFGyvhmmjVAecjDwGnMUqiQTKuIUsiSbr0TMx7HhHbynn+r5fN5T
	WMop7w0BYzEc2+P/+AMAcJf3xoMptA1+ko1D+u0UqAJFlwhqZ6whJl9goePj6Txyg==
X-Received: by 2002:a05:600d:6510:10b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd971ebe94mr952085e9.20.1797409447976;
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm120624535e9.13.2026.12.16.00.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Date: Wed, 16 Dec 2026 08:24:04 +0000
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, Simon Horman <horms@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
In-Reply-To: <ayHftEEAiiK_Qp8q@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local>
Message-ID: <ayJKpBwWfTEwUjnf@chrisdown.name>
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

Hi Andy,

Andy Shevchenko writes:
>> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
>> -	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
>> -		 name);
>
>Is this a potential ABI breakage?

Not really, since netcons_<name> only came in with 0d97bae9abbe
("netconsole: register one console per target"), which is in net-next and
hasn't been in a release yet. In every release so far the console has been
netcon0 (or netcon_ext0 for extended targets), and 0d97bae9abbe already
changed that. So as long as this lands in the same release as 0d97bae9abbe,
users go straight from netcon0 to netcons_<index>.

There's also not much that could depend on the name. netconsole's consoles
are enabled without any console= matching logic and they have no tty behind
them, so this only really shows up in:

1. /proc/consoles
2. the "console [...] enabled" message
3. the name of the printer thread

The first thing to use it as a key would be /sys/class/console from my
per-console loglevel series (which (unfortunately!) isn't merged), so now
is the time rather than later.

Thanks!

Chris
