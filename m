Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866172;
	b=TStk4HgjGnKAMKU3eShAFDXcCN9T7rt5dIn+BzCdZ5joEHiiZ7GhsSBktgARENfQw9gm
	 B6mcfT8lvXpkmBv+rXTwEbx0G90dXM3P+r7ZbdF8Bx/KpXgJGEhQcriwPHydDOSLFt1ST
	 +/TPDiKNWfPX3TiUMh7P3G4u11aoY6u4Mag9/I3kzB7YoXKAHF582zBylXHM3ttgAvM8w
	 eQ0z1QzDDX2B09RKEb6s7kcGQZPboCgEKX2selQi/7qtcOwHq249cTkWRRanfXusFr0w8
	 vnG0rubZoagpuwPLZa8m8pAU0gUW7WJ5ESehPfb7BFiAjCk9zvUYt3/YizPLPcUP2DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=JmNz9KPPRLhgFavpwflng0EarXagziKr/0nNe+04qb8=;
	b=kalj+aGIAReeAZ1tkxKQwyWJWfPTNRK0nX0GO3kZMMjSZSbR69a4ghYY1Mt7EoaWr8Fu
	 +Z02AE6qrD0ONkpVQ7ntfhRGFUwbKsPe+u/B76Tx0zPIQ6nxUkVFQTQa0roqCuafNrioz
	 2UKK6cCyNhFRDlxthQHFmPx8g0zY/BAlpgelai3VMrcY3coZBaN8FMfezpClU/K20n0L/
	 npIfZQMhiW+nA69EqCZkxrhN+LKF1urKOWkurFN+Zk+MbkFFiip5w0CtJCpRXhdUhAaig
	 rPJxWe3hF8FXPK3i2vz8IB8xdKKqX1Yb+xSPt76skZHCetbJNDUVTGS13rhigBm7IJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MxPpNHoj;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41B7606A31A
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MxPpNHoj
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso942558f8f.0
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866170; x=1798470970; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JmNz9KPPRLhgFavpwflng0EarXagziKr/0nNe+04qb8=;
        b=MxPpNHoj9aXqID/WZbaoq7CA+i8c91m0z8mCNOwWo61nBryeMUw6fW2511nNlk5xPU
         G/iFCwVtyBD9arN16ZvizGN/su2zZwAZVPW4l27yA33vUNLCm7MheNRI9cQJzkGOG9DV
         lsmy8ua452cmizNREbBkuvxk7JOmmyki8du6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866170; x=1798470970;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JmNz9KPPRLhgFavpwflng0EarXagziKr/0nNe+04qb8=;
        b=PSwIzjkZHKV/NlvBTg9P2IPc7XpcOxTq0CNIi1w/icKCVSf/D3bq1IPyaTL/1fUixA
         9T1Y0aHzvV2//GZL/CGgDEjwLrJFPUTRIilJR9bsWppBhgsAXTdh+qjIRFuPOgJgprTc
         scAcHVpk7EYd6ocrDrBxnKjufexVK8/JxMER4yCDDxUBXt+6sY3XjUNwfYawGjMWjbVt
         UPDb14CFJIoh3SOytElFuNUuV12keFzB1yUiqhNIZttq5HLzehqFwxk2DdG4e/7mpKUP
         gRX1pQWV0G8Rs8yNEhuZ5sk3pPJCVeGoV919FfzamYwLuQ1BLkroxksXQHKl2DLNVGpy
         dKaw==
X-Forwarded-Encrypted: i=1; AL+hErHH08UkxmtH7lEO4kWGjwb+PA4F6L5emtTPaoA31JpndH60N7HzXdsGIw9HXGX2vdfLgr4sYaE=@lists.linux.dev
X-Gm-Message-State: AB4q+uH2ZbMZ7PMfKAnslEo5zaVMlAGnyZIRJaKdRb6cDZMEaJwI48gh
	dk+yqZIb+WuGZViGy4n/O6jAa40BAyV8uRV9PJLlhaHqXhQbdzc6Ihb6VRqthlx/yfg=
X-Gm-Gg: AZFdTZeAQr+358w26/5k1h3E0AyrL2Zw20mFbv4cPopl105MZq/9EwVRSmhvEP3d01T
	Vp5XZcQMtPapZGOioruMalSqCiMsWutHjNCwezeqlM6J0nrgtnDQ40aec91xf4G2OQ6pEpk4YR/
	L8sTaFrS7M4rAsnzCJbf/PlI8+neZZP6hdtxklzI2MemtVVgD40GFM9qUiqOiOy4I18cWflAb5/
	jVsvDTdEipYWW7ODCKTYp4W/i3J80kawAQzgm6ewXVXC2n5Wj24zns7Oa9229SOL0NDaafAeEpW
	Xozyj/xQP/B4ESyi6KCNTgSalQPLu3+1WX0ThuJcSWXVpAh3qpfUQqFvhTb49wxFXM6aRaZHWbz
	6FrDfYENeJ60aTirTH/KeZZXR20cDJgowgx63IEyqu1ryIlbrJitNbs4DDixFRjO+Ygh7TN6J3e
	9229uwuI4PT8LIQJNRUnF8BDUzCMfW8/Pzb1oYlp9ytPkOJAMpzMyT1DLrsW159uCBHYbhzVWJ9
	v7OcoBysqxsq0clK/RgbSzd4nmO6SZb/9efQQtmcaknsWZA7xyRxxNw0fu8RMANSJw6np7XDko7
	tWVZbMB/tegGIhEKkrYP9sf626Ubq6pYNvDcJT9EULnzLH9DYBRdavmbnDKKU7LqG00n/Cx+cWi
	rRCnEU3v+uJmGjP09JVjbj96wyFN+Nc5g7IAU2qrWw5r45PmKPu8f3jWA3h2V4RCMdrUjLKokFP
	garSbHro5EAdqfe04FPYN1ExxAGRCW80jmzPAsEO2OOx9d9HyTPa250ir2ocKpuDuqIcafl6hJ/
	6/flSA9nRueVPPQ30T217knEXw25SU=
X-Received: by 2002:a05:6000:22ca:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4eef5d39500mr10990756f8f.30.1797866170356;
        Mon, 21 Dec 2026 07:16:10 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm18452455f8f.23.2026.12.21.07.16.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:07 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:05 +0000
From: Chris Down <chris@chrisdown.name>
To: John Ogness <john.ogness@linutronix.de>
Cc: Petr Mladek <pmladek@suse.com>, sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
Message-ID: <aylCteUq4rdsQhGo@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org>
 <axtvrdTnNAbibY6V@chrisdown.name>
 <axwm0OuMqe9xqXSc@pathway>
 <87bj6p9d24.fsf@jogness.linutronix.de>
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
In-Reply-To: <87bj6p9d24.fsf@jogness.linutronix.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi John,

John Ogness writes:
>If we can strictly limit @con usage to determining suppression, then I
>agree that passing @con into printk_get_next_message() makes sense. And
>a NULL for no-suppression is an appropriate solution. But please let us
>document that it is _only_ allowed to be used for suppression. I even
>suggest having @con passed on to suppress_message_printing() and never
>touched by printk_get_next_message().

Makes sense, I'll do both in v10. I'll also make @con const there, so
that nothing can write to the console through it either.

Thanks!

Chris
