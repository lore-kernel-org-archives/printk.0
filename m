Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524831;
	b=AFwpC7TCg1sPza3c9iUG8kvCUHYJBx1XHP5XAo94zgqyV0yjCR2HlgqeKHKaiMZ9h1j5
	 60nHDx7VGbi0GWx8Z2uqJDVfx89ydWz4q45U78vjnn7ZR69MtrC1UZvDS/8uwEVCH09X/
	 v5czqUA3gb5+qCqtDeq3LfZWejGCpbeI8odEHrb9+GH/y1qA7aNa8rxdx7xMfxpx0F67Q
	 J+/tBsIJPucfulBsVCcnKO5x9Rw/wK0SdjqQx3SqJYQLKxW6/Y0+JT3YH+B/5yUbqXKRa
	 X/hTXTQIn2vRUk16cn+isUO+dcRdgQsDOuDijXF+0z8o33bs5fzVNOAGq4u5cLtJIXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NcAJWoYlY5weedFz5B8jeLSh4Cx84wrk2ber2RN5jzI=;
	b=Snd3ly3DyUU9vdGG7X8yu3tM4wyz0X3/+lYHKrr0LPldXmcgGYvVUciZr0v1+Itg6S3q
	 S8pJjJj/wwp3EoSJg3xa5VcHo4Ejq4OB1CcaW82f2rlwh0BKDAYGmRll2c630NYMjqg7U
	 avHU0js9/wwO1k3uYXtvPnR4VUoJfnv5cF0UPklrQ1hv8qdjumFIA9XB0/XGxLQ2jIXDI
	 w38r163LuJhXH/dEM8vvfhpka7beWwTZhq9HEup8m4nZSqEjdizzgJ7xC1df6EE4gRmxc
	 WWrw0H5UUBrIJt1Tm7y3iX5dwkoId5ZfADOvLIf4osmwwS+9nug69t3vhuiJBebIqkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QCyU9pWV;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61379606A31D
	for <printk@lists.linux.dev>; Thu, 17 Dec 2026 16:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61379606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QCyU9pWV
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso8611015e9.0
        for <printk@lists.linux.dev>; Thu, 17 Dec 2026 08:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797524830; x=1798129630; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NcAJWoYlY5weedFz5B8jeLSh4Cx84wrk2ber2RN5jzI=;
        b=QCyU9pWVQiJWvlGKuNC2QfNzvgX3YeEGguHEQseO5yIYyvmRKbaXeh6eAKZnVv1Ww8
         OkSjqEGkSJ7PSKUwKGKJD9dhldDQZMZ2JluBgML+3fLTwYab3GwprqmP0CNNupnfkG3d
         PE9r9ckbAr24N+drNwQ+e+xvESMd5997VkThhJGGKGX46Ws+VMzNU93OvKtnzeF6Wqon
         YYxObGBNJiV3UzxqHzsYGiKnbZpALPM5MZYNF5dw5RN6Cz+XZAA69xd6snkwzE5BPfR9
         dBY9KeWv/yQLhEce+ODHMG15qza8wlcn40+GzRMXPF/5JLYpx1uC+WbskU7heoXuap/T
         FZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524830; x=1798129630;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcAJWoYlY5weedFz5B8jeLSh4Cx84wrk2ber2RN5jzI=;
        b=lvMXosG9jQB2sN6mWgTc8D4X+SWKEWX8mYoC13p7K18NUym7qKa2x2gZ+B8KcK02gW
         /DuSUyL8NQuNSg7r9KGNOmS6yGSr2IPXQYWywSOcEArJ3WHn0MnMycUSPUHwlQLbJk+h
         JgWnmHBIwSlAWmE/I+geCZhMquGuQlWT4a8jozZXaNz/KD0ZPLkwIg2/tZl9tizVy3kq
         CMdSMqlIWXBhrBvicxd1U1dqQXVU0OXFZwnGAROzxCqHyfQRHjBGXGmM7HVRxEsT7Zdg
         9yUErkePiaORePgK4pNFz5haCOYqYeVJecXrXCRzVOvIij8imF9+lgyEex5pvtPKLI50
         o+sw==
X-Forwarded-Encrypted: i=1; AL+hErGi7blvwTJQ81gPA1ETG1/F3ecb35t05rCfqhFQxeL37BuECboVVuoay4qPla6PLEYLgInvfP4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEiQnGwcjf377oC54m3np7sHY5jLFC/kwMMNzT8BkcRoutB0i0U
	4LFNC+YGNtp+iPWY83MhBoymeB29syIlGjYs/8Lqke+WU5eH4LKC7jFYxxFtQ9N8DC4=
X-Gm-Gg: AZFdTZd2ujwm6lvNXGAfmVfthx4rnAz2Dek9lNuiV5xAdrK0wRaAcO8cFmMd8nCizR/
	bfUso4XnoaQ8EjAPe9uPeL6wOFcQPIdt8+RHD4+ghhEPpwtRkKE0prByeOw6Ouinn6VH3llfbvY
	ZleiFLJoqRfY+I26Ty7qKF0RpSK6T7/xx7nbubaWti6PzRdQhuVXAw0hjRAD6eTmaq1YSEx3c6V
	E0dMqDloR4vB90tjuu09LnVPLIN1F2JhvIFpNfQgrVbdK/ykhz5SXwHTSkd9PW8Z/54h1RXgKCv
	Cn+HWwzuX7kDWiU1qZ4/uqR6wiwwdzR2Ul1VI43arA3fD9/2Fp08p3suJGuqvXf9UWbPdELh/mA
	P90CfM0b8+caD0dipD9hEMerZilP9MJle6bHdVHfTcpYsUEaq1KIBf3SzkfLlw7/2g/a4X4NzCM
	dWJWRknwR8fq+vv1RmFEocdQ9qRcB29pyhvewE+BVFtv39rMIZjX8CgdPln3M2YXoV46+auTZGu
	3SzvnELW6iq2rSEnysMTHReG8fyCd5EBWPQaemX9Gpkp9kBeuIxBJLWhco8itRiDTUUJcr2jVNt
	14GzFDuE55NNGOU3y3gU0G9nu4SIE2dpZ0cKqOa6yh7LNARQBRxR
X-Received: by 2002:a05:600c:64c8:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bd9e0e58bamr38709115e9.33.1797524829479;
        Thu, 17 Dec 2026 08:27:09 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm233366405e9.14.2026.12.17.08.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:27:08 -0800 (PST)
Date: Thu, 17 Dec 2026 17:27:07 +0100
From: Petr Mladek <pmladek@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: Preetam Sundar Das <daspreetam4@gmail.com>, rostedt@goodmis.org,
	andriy.shevchenko@linux.intel.com, linux@rasmusvillemoes.dk,
	senozhatsky@chromium.org, printk@lists.linux.dev
Subject: Re: [PATCH] lib: add KUnit tests for num_to_str()
Message-ID: <ayQNWzT66EcYukdJ@pathway.suse.cz>
References: <20261206061218.114152-1-daspreetam4@gmail.com>
 <sashiko-outbox-252213@kernel.org>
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
In-Reply-To: <sashiko-outbox-252213@kernel.org>

On Sun 2026-12-06 06:16:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] lib: missing num_to_str() export breaks modular printf_kunit
>   builds
> --
> 
> commit 8f2a0b4a67d8a13f9798af8957d6af1b7884b5f9
> Author: Preetam Sundar Das <daspreetam4@gmail.com>
> 
> lib: add KUnit tests for num_to_str()
> 
> This commit adds a KUnit test case to lib/tests/printf_kunit.c covering
> num_to_str() decimal conversion, width padding, and buffer-size checks.
> 
> > diff --git a/lib/tests/printf_kunit.c b/lib/tests/printf_kunit.c
> > index 11281addf7afd..065ffb96847f0 100644
> > --- a/lib/tests/printf_kunit.c
> > +++ b/lib/tests/printf_kunit.c
> > @@ -828,6 +828,43 @@ errptr(struct kunit *kunittest)
> >  #endif
> >  }
> >  
> > +static void test_num_to_str(struct kunit *kunittest)
> > +{
> > +	char buf[32];
> > +	int ret;
> > +
> > +	memset(buf, 0xa5, sizeof(buf));
> > +	ret = num_to_str(buf, sizeof(buf), 0, 0);
> 
> [Severity: Medium]
> Does calling num_to_str() here break modular builds when
> CONFIG_PRINTF_KUNIT_TEST=m?
> 
> num_to_str() in lib/vsprintf.c is not exported, while PRINTF_KUNIT_TEST
> is tristate, so modpost fails with an undefined symbol error for
> printf_kunit.ko.
> 
> Since printf_kunit.c already imports the EXPORTED_FOR_KUNIT_TESTING
> namespace, adding EXPORT_SYMBOL_IF_KUNIT(num_to_str) in lib/vsprintf.c
> would fix the build.

Yes, this is needed as well. Otherwise, I get:

  MODPOST Module.symvers
ERROR: modpost: lib/tests/printf_kunit.ko: symbol 'num_to_str' undefined!
make[4]: *** [scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [Makefile:2194: modpost] Error 2
error: Bad exit status from /var/tmp/rpm-tmp.i38RWg (%build)

Best Regards,
Petr
