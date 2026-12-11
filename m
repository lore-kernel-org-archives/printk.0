Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960174;
	b=CKpt/TkdPRpD1rLtp99uVq8VQunFaY6hgvtuHhjArULAi9Li51riVis5i6G1jX1uuxPZ
	 TWuBv9tcCDI4yjawNSHApCA9zHK4fAHseCG562cMRmFcraZCihuykvGIEZxOSXtLELs6l
	 gH5QwUUQfL1+zD3eN0ixZe2X9HZTSIM8Fjd9Pe3uJYIfk2mzLyCIoFrafww87Oo8tmT2/
	 mYUEfH1Kpo4Rn9hq3XNKWpqgvlrcv4N5xI3Yhi3AMAXCuFDqX2fYufSYretgCSQqGnFT9
	 07ceMFkFsEoLyFH8QXaPWVHDYiXVBY2i/5b/lE2HqfOGa4lf5mHI3p34dvFpkpp3YjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=xmmQPhbO9aGVWhYqEF4bOsOOGJdb8j7xXbhZECx44ck=;
	b=wbgMYW3D7SDFD5/i9V8Np1P2OkzFvzUdEkyuCRPzDFAqBBzW/y6LHWoFbKF9qy55vR7L
	 Fz1gZeuyG0v8Gzk2WcqUNjXF2NtrA+LvAuXCVcRNXLzkKEXIwGKDm1cCia99IroW03g3L
	 ggLs23mVc+EaR3Z4TuthMMAklvxOehWnJPcHggn7Orj026MzMrsrDvZWaEemPitTUff97
	 NJR9u/DUXzJqZ+cUVNQPe1R0Lu6d0QIJVONLCJSJ/bAmnhsEuiLrD4a+xZhjdDjWSUKPF
	 7yh2zgNTXvrKny3fxkvPYJibFHJW5LfaYrNSOvdjjt9DhBPbjrVJTqLJebIMxe/LloQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lp9TbJks;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BBD606A31D
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lp9TbJks
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b724a664ebso4120247b3.2
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960173; x=1797564973; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xmmQPhbO9aGVWhYqEF4bOsOOGJdb8j7xXbhZECx44ck=;
        b=Lp9TbJksVUN7JafLZb8AIp2Vpe7Gr99swLEcrZfTtWZhYGg2ecCXNnHFN/WWIEVLYn
         L+CKJQWo+z13BMae9GenUPvwARpz7cSL9IhvogCGthn7DoDHPc0XicH51a1G1K4mzsho
         0QKnKuRzrlF9qCJ9S64npBClVs/E9u0EpPjD0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960173; x=1797564973;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmmQPhbO9aGVWhYqEF4bOsOOGJdb8j7xXbhZECx44ck=;
        b=VNtKmrFaLyCSnYCMP//RquUDszS9NvstyBWYsJzybsI/T8rVgoTrMWxrnbC3rj+ugt
         a1RhIBgjelkw4SCatLDr9Hbn4x0CCzAW010eOFeECthjzWTH1QZ4K0dUC0GgI6Bj9RPD
         2acmBq7XFNsecu1Iqx18qrW7/i3GfR2RcPV2EAdH9am8KXJMbhD63P3is/X1v0+rEqNf
         7Jt8P2MSE+OuD2yc5fFaVlptuoenQD2pe9yJmHwio5sFwB0tYkpZ3NO4ILNQJaVlkA99
         CDs14I4qZTw8Iut2Yk1KMyBtQh66HYqDLuD+pkUjmqRXp8TxPDph7L6LInZghCgOQB6b
         /8QA==
X-Forwarded-Encrypted: i=1; AL+hErF07osmTPPXTQB02ujx3Wv6tO7s1JH5xh+RsoaR0KP8WO/hn9fKmEsy1SFtMSLnHELWYP7eTP4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+q5OrJIFzxjOuke/ER9OJPV7GsfdH8AD8mOOtSmRS0H9er4QDD
	MYaLY6+N0dvo3N8xKbQTVddAc5aVkUENIB6UYwK44HyhVS6Gea0if5Q5D1kFTY9vaVo=
X-Gm-Gg: AZFdTZeweCHG7ItAkaSR5g6Geg/3t6poHoVqEKWOX35cZlS2x9imysAii6KIGBAcwao
	O0+8gX/Lk9OwQdPCfuzQUvj5zVJi8cC+SGDgezfWk9YO63lSJDDCz/s3LSL/qzL0agJy0WQPTE+
	tzZa8LUUj2BVROxyXQLGHGm5+U5kNZ+tOsQt85vsA79AAcdpdwqq5MRlSfpzByrxuNdVGuWsOXe
	WrPErjMwWhezSgP5ifsZOwXdFJs8eTV+xxoDJ28k/yDLgQgKzabLdw3P+WlWYrs6GCxW2qZRj0R
	mYD3iRnXd4ZbE/un4GOQfDlzLbv2vTxsa2hlGX6orsTpRncsqiTMvWA/1RwEjjQDy1a2Zq8/V4P
	iIVdPkRtvCf+qQoKFoVoeRNFEN7MQ45ygUpXNmg/y9tbjMzv5o5qSC4sARBNHjowAl9T8fV0AZv
	aAUAZF1zyTVmSiOklukTeh8uD5V2zMTMjAeNP8RH7Zn+HFUhuQR1u1bIMSZIUF+Zpd+CGVjgkx9
	OcNNQEMDlF5BdQoRK+0vtRFk/1qjv0a19eqLYBGiYKjr4JBo9+ltsxjUfTwXkiqXGQsGW3V1KO1
	di6UMxtRuK3iwg2sGSAmOKgxWHwbv6coASiHGx5CL+jZVQlD2RENl6xqqL79fS3xdlN2xN8uavB
	Wx5Obp9pZkLajJdBLDQG4NbCFIgpRY66ODadKDCowOpepYj23oZP48ZmavdOctLdNmvXoeogc1K
	Af7bollByhGkBGIkYhyo3r+ju4Zn6U7ptG06GWZbfMck+XmH4ir4i0RpMzgx9Th5DMGJwmhIf5e
	NRj4lxH/axI4eX8/BE=
X-Received: by 2002:a05:690c:38a:b0:8b4:ce97:ad5f with SMTP id 00721157ae682-8b75eab0f14mr6641097b3.31.1796960172759;
        Thu, 10 Dec 2026 19:36:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm5258807b3.6.2026.12.10.19.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:12 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:09 -0500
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
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 01/18] printk: console: Add a sysfs class device for
 each console
In-Reply-To: <axrdlRWteFEe_aDw@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org> <axrdlRWteFEe_aDw@pathway>
Message-ID: <axtvqROYYdIx1fvQ@chrisdown.name>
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

Hi Petr,

Petr Mladek writes:
>I do not have strong opinion about it but it looks like a good idea.
>There are people working on reducing includes to speed the build.

Will do.

>This would make sense as well. It would make it symmetric with
>console_register_device(). But I could like without it.

It's cheap, so I'll add the helper as well.

>Good question. I believe that it should not be a real problem because
>the boot consoles usually have another name. For example, the uartlite
>console:
>
>    + early console is called "uartlite"
>    + normal console is called "ttyUL"

That one is fine, but the report is about liteuart (the LiteX one), where
the earlycon and the console are both called "liteuart", so both end up as
liteuart0. I haven't found any other driver which does that, but.

>I am not sure if this would help. Some parts of the sysfs removal
>are asynchronous. But I might be too pessimistic.

From what I can see device_del() removes the directory before it returns,
and only the release of the device can happen later. I also tried it with
CONFIG_DEBUG_KOBJECT_RELEASE=y, which delays the release by a few seconds,
and a console registered right after another one with the same name was
unregistered gets its directory.

>Well, we might solve this when anyone sees the problem in reality.
>It should not be a critical failure.

Agreed that it's not critical. That said moving the call below the loop is
a one line change though, so I'll do that in v10 unless you'd rather I left
it alone. It doesn't help with keep_bootcon, where both consoles stay
registered, but then the warning below covers it.

>We should rather update the drm_log driver to use different names.

Agreed, I'll send a patch for that now.

>We should warn about it. It will help to prevent introducing conflicting
>names in the future.

sysfs already prints "cannot create duplicate filename" with a backtrace
when this happens, but that doesn't mean much to someone who doesn't know
where the directory comes from. I can add a warning which names the console
in v10?

>I agree. It would be great to add the assert.

Will do.

>I agree. We could use "for_each_console(con)" under console_list_lock().

Sounds good.

Thanks so much for looking through these!

Chris
