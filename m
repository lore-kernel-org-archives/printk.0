Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960193;
	b=cbBlfgBuCv0FAQw49M62hGnNf5vtShoaKq+ezH+BlvAJ57lmvUe614wRuhqVGB7qqzOJ
	 xGsjrF4yhNsuvKJmA4HxH1/P2hdpCwnZm5uD0ihn2ZgGi6SMTItLXsaiuKl2eOHN+d5dA
	 8k7WsTuNm3k/GEaFPi3dtHEV1xJSeriOq3CBfRZj1c0Hljy7go4RW5JtwKezdmXo+Xo2C
	 NO+l8drPQLahVS5S571eQ/kBrMakadxuBy9T8t78CKw+Ngj8mRcl2ouk56omIckUk7Owb
	 ZHii8JdhvBtZjUyTA4Vt/0tZ4MMqhG2hGNyYwBuJTvVeMkXSmLmkgtGuHMJVfslOc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=AXirMrlluvARsqxLSJLDbmOFS5gSS03nhOaxDb2TruY=;
	b=tbgWGbhqQP63SzKTvOl9rWusrylxW1cAqUjeJ5IOKrJwOqpL/zIF1MaCaL8xqMYYDya+
	 6kbYH1MCSyDMUje/8pySyzVyBwtK1ZP9boq2Yh7d1MzJ5fEdlNzgRThmV3tAeRmhejNRB
	 YODgUcTJzkv6MOun65zI7zeCSCyRNjjh6AManc7X2FX95TotVjb0M13lEwDC2gyjgr+Kl
	 3fSA7kcref11facoUqGvxeJg8Mg6fl8b/o36wjIziI0G6yXXhvQPeA9w96BV0kwaDrgLq
	 4YgiA3H8J8RhiKNt2zCL5O46ftUmlSr2cGGjNUcRHbixW4gFvx4Afe6EuW0pxsluxfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v5iK1cZ9;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0303606A31D
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0303606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v5iK1cZ9
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b503e2a87bso4402787b3.3
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960192; x=1797564992; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXirMrlluvARsqxLSJLDbmOFS5gSS03nhOaxDb2TruY=;
        b=v5iK1cZ99DJ403stCqoMbIAvPdP9bFdO7hR3iGlY++oI3dEJow8DXXNF7LOAzBux8X
         eg8WleZa72iopvv3cEGze+Nfdfhd4geh0I7L6wAP9zdFyDH4sWZvfz8VpyYHFftJKKx3
         W+YPCaehq6LKM4XjSvg4cGqYaHE2zD1vaxHTU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960192; x=1797564992;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXirMrlluvARsqxLSJLDbmOFS5gSS03nhOaxDb2TruY=;
        b=WA3rXTbvTT0hLjSAPyG+oEdjvJqYrMkn1RdI32nBOUIV9dc4aS2GqpeNU8tbHuPC20
         pa9hWOhztEUmqa0cvH23ZHeV/Hyfa9p+u4cV9ptOCbwPL9IGdBRXP04nIdcQkzJ9+Seb
         Xo09NizsHwZwKUAkQXNP+YZjBxN3VpD5WvE3mM79h3flhRO5QsATlwTGwHf3PuixmtRF
         afb+cE7qIPsJmVGqp8m7r/ySaDtOgExlTZIPp3AlJtT0eswYJfYC90VhUG9oIb/Lpjfk
         MzPUZS2GqVjWO6Uu+FixtASELguSFcZ6HhHSf0b9aL7br0N7JrcPzG2exR71LJzmId3O
         D0xg==
X-Forwarded-Encrypted: i=1; AL+hErFW/INlaBWXlxyVwDEej0VzkmDGQ4mtIibhWclm0naFkQu95vEfziAZNH8kwOoteU5OPEgpC78=@lists.linux.dev
X-Gm-Message-State: APuU4Z8o/HY/jOn7zejtJyb9GOec5wbL/TFSfetnfLt6/CnWYuoldZYM
	EwCvgZZ7JnCDfxLCPNvQkpHrtabDq7rMuNZHiwKPSEBq6VPRNgvRBeJSdtpCf+euiIo=
X-Gm-Gg: AZFdTZdBXhpS6BNauE4HUlGGCwp6aT6B64Gc31nDY6+RWhJsAbWWllBRL43csvMGp6W
	f3G84cjfIR6Qz2DUyEHl+cSXAC/YcE0+FUe7ickYFj7qPjTtrb6/Guq0rpxvdjNyjLoyJS8vATl
	PfSMOf5UI5n71091U90v73Ils46NMicIrRvGhzyhAKYAmuPVFzmspod3mLM+EkMOTQ0k73/0LHr
	hyWSTkzdAYtbK6YfORVw3vDYW0b4FDUfN2NkTFnnMVdBl9yfNPe1e5m5sij6iGPS+qbWU65Fi7Z
	EOIhGmuR0TCxNn+goOUeFeKhVpF+UHTQRXf/RfZkO9P3wg14w8lG9PdAH7xSrxhG+CH98d4AHWK
	lwY/2f8mHAbs5+KiZip8M+bLhcKQcXl7hNsQReuGiaoIIo2tn0CQx3IBb3th1rBCO39+rj+j8FY
	i9X8mWvuEcF5q1Qd6WnzSuJDm/hVm67Xuql8mIOo6wuXlFsAWMKeHD4fqwvD6wEoxTLZ9GqDABP
	bbR5kpH+7zj+Q/DT2dXrgV44Ldls3LiXDn/mTrfs9T5nHRvepu7IMXbuhX9vG+w9gx8kob1isrx
	PevAZAZ561XbmMmiphF4gLSAN9yrQDyyMURWNButrR7YD1j8Fe1W9DVOIC+fa8Gq/5BVXo8Z0co
	UyqegO3Rd+cl5zNb5vw9mRDmyaFtnosxT1LDnaJUhiIAjYF3oBABmdiUyXXXo6xtC/z70EyRuyg
	dY5n0zkcNc1HfUN4oumq2tV9VKfHJR6aEYKrTYu300SfOf/LvaWmYn9COZZiFcbq/mePUamBdbr
	/vd/aY/jclO6BMeZVY=
X-Received: by 2002:a05:690c:a602:b0:8b4:cd2a:b70a with SMTP id 00721157ae682-8b75eb27f34mr4943137b3.67.1796960191920;
        Thu, 10 Dec 2026 19:36:31 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebdca3fsm5126087b3.32.2026.12.10.19.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:30 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:27 -0500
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
Subject: Re: [PATCH v9 16/18] printk: docs: Add comprehensive guidance for
 per-console loglevels
In-Reply-To: <sashiko-outbox-253293@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <3a6cc772dcc5d5fbcc876849a54595c730c41571.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253293@kernel.org>
Message-ID: <axtvu-kqkqjiAq2E@chrisdown.name>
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
>Does /sys/class/console/netcons_foo0/loglevel actually exist?

This is the same as in the report on patch 12. It exists with 0d97bae9abbe
("netconsole: register one console per target") from net-next, which
printk/for-next doesn't have yet.

>Is this troubleshooting step inverted?

Yes, ignore_loglevel can't make messages go missing. I'll fix that in v10.
