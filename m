Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524318;
	b=Bkgd/NdBimskCfcwDcVzra+1dUQEiH9otQYTDB8r/BvrzjA1ifWySd6njzwela/vh9BQ
	 6iP7I9cZm/CeApRENLnXP3Bhiq5rbqpht3xh4hAdMVBTHiD3gI9jwdynBu8rbNwKPoI9e
	 xeBmsNBLgoH7wpO8H+y6VrwZ04EGTapDgy7Bb9xhDW0V0w+rOl05EpXTAfRDsFHo027vE
	 urG9v5o1a6T+rk+f6/qwgQ4xxOJIoOlGYRf1185GLc9lbgjg/DHkIncxBcFBlFJ17UDGE
	 XqLX9eg9U6qLKF6ZoVidE5+DfZloqBkPRNX7d6mgUz23S/j6/GClzRYbUkpkISIvZow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zjFu6+ADNJH/Zoyxvos3ZXQ7t7177fZcJAm6dPWo2eA=;
	b=u9/sk3qj6zUcxrybhz0507oq9KkSAkRwIe1TOJzDVZh2v+PUfzJRjAnrybFlCuX3x0dL
	 qW5PA6mrTbAX8+OFvOL9/vLqX/cHJMkpwZHn7U/ItBvAHXRTTFOn9/XtUSaTtJuSQiALo
	 SGUOi/SahlH5x8Lm6d+fGp4ajV3B5LbvhKbqtD17X6k3McQvahwclCey21kQnRudRwxfu
	 ipcF5msqTTh7C7THjjIg+3bBIJZihdj8mWiHTZRksxIeEFk+wIYdb//LmCeV81UfODmVL
	 yp1h0aBUoN7v/JBcl+d5RTuWMBLaeanzUqc6jbYjCv8RHijcZ62fFQbCAmNodGqC31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=g5B34+UZ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C05606A31D
	for <printk@lists.linux.dev>; Thu, 17 Dec 2026 16:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=g5B34+UZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc28257948so7732225e9.3
        for <printk@lists.linux.dev>; Thu, 17 Dec 2026 08:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797524316; x=1798129116; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zjFu6+ADNJH/Zoyxvos3ZXQ7t7177fZcJAm6dPWo2eA=;
        b=g5B34+UZwRxEp92BYbH6yKoTvOSlPK5Z7Yx6KuWi3xRj/YuilsTabNg3FfpkILfsSM
         8hg/AaUwFVNDEvZKr45WPxUJ0FNs+Spn7E7/4/UTqqzKrf8r0iRyqtqqhXwRmy/8SpOO
         VB8cKleyC51F56aDoPEVaM83r8h7vSNLeNppCuH5LsQjp5azPx1j4/uUFQSnTUHRH6wc
         oVks/K073EvT+jkWCDWsATiClHxC/LUohpX+fQpX797Qtr1D2kXUo9kAnAPKqPQxIvNW
         rcJmInSH+fQlw3wkIcWFN4gymRYLSBCgDRivROihpaDc8mis/VhGEGPqdElvTfrkBZCy
         7UFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524316; x=1798129116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjFu6+ADNJH/Zoyxvos3ZXQ7t7177fZcJAm6dPWo2eA=;
        b=yr7I40ZrRFbGDdkunRMU+y07IC7NyS3RloUg1eKw/z+S/u3AwazR/FyfuH3hA8Dm88
         Z//OWPvcSFnJTsgwckr3afg2TiCONg1HhnK19dV7rD7o4SYrEo2IvY+RbRw/A4H/IOXC
         mHUgHqhkHxY5yghxiqTT+iitKolZlu7URdmefCKPvAOwiheW/fy6ynZnZFModTHE8/9k
         ubdF7LFj5zSTbanbaC+8BxIfBSwdbgPq7xWsLqnkxLvcIeW+7rr4cirn54zGPBvQrhVd
         Q3CZAHfTJu0HIMrQ9GZTYl0WunNzDLDZKZ4E7oArEyrDRmcJSqmKBX3/z+AJA3tewcwN
         1aAQ==
X-Forwarded-Encrypted: i=1; AL+hErE3XtGAsuBNoY33gDv6Db9ee+7lQTIbjAzqchmNVLoMb7FZ5+68FQcwsjTbID/4JliM+7cZ5YM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHG6K/6J0vQuoA8K8Ir6B22tJhxDMm8Oc95/+KsIXOe376Op4cx
	zDuAuE7ZEl1iJcZ0XlvOovA7W0GekmpJiJlTn7c/pgtw8HgXmJEuhbcywCVNMgklFcA=
X-Gm-Gg: AZFdTZd2cghzfsJbmo09J25CWd6u03Ar32bWodRNTQW8tk+FeXoGz1KUrD8iExyxgKq
	55fa0S1FYDM4mkn1jLSpwQUfeH6Hc4yhH1uvx85EBw/ORNR4ExF+gO3wnC9YDBB0CeQiNSmoY7s
	FPaqJCbHvIkR/RXz5s4vIe3XU2LTH4adl4VO/qzDrD/EU+Mts5aLbmFs8jE3wK8JTqCyVIFITAN
	ls/1bZBRPHYgYGZ89OEprLruoP0TJQ75MSy8xPZZTOZOTAHOZj8tpYsANpA01CqW3cXeIIwR7a4
	vaqeHxukWfCjlTlUNaJHEb/5EfJBHoGRSYE/BW4ol6ONqxRsgVvc/doe0YJbSYxZvBK1c/EnQ4S
	X81UU5JM/wEa5XPS/hiwKWCYupOcLf68hClvUJURrSYad21ZRSiCq6erQYJNtbzVR39N3UW8qHP
	05n4eH3BJ8Ry5qeo0v9JC7UGzJTd2fxR2EsdXmwi1bjKZGeqkx9Uceu3LbbNsrRfxWppdsM2pgL
	olIrEmgrnCUgpN8CN6jJ/xeXXkeQpfTdkeWOm47B60T1un6JLuSEMhXLbDPK3MHBEp5hYG6Sskw
	i/D6I8ZChe830zKrG5WXTvqS3sUPCaykIEYUJx7bi5bojZhOypkO3iud0XR8lFiZlRhI9qkpQw=
	=
X-Received: by 2002:a05:600c:1388:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bd9e0fb8a4mr46011545e9.32.1797524316593;
        Thu, 17 Dec 2026 08:18:36 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm3001819f8f.6.2026.12.17.08.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:18:36 -0800 (PST)
Date: Thu, 17 Dec 2026 17:18:34 +0100
From: Petr Mladek <pmladek@suse.com>
To: Preetam Sundar Das <daspreetam4@gmail.com>
Cc: rostedt@goodmis.org, andriy.shevchenko@linux.intel.com,
	linux@rasmusvillemoes.dk, senozhatsky@chromium.org,
	printk@lists.linux.dev
Subject: Re: [PATCH] lib: add KUnit tests for num_to_str()
Message-ID: <ayQLWlpVk0tDlgCL@pathway.suse.cz>
References: <20261206061218.114152-1-daspreetam4@gmail.com>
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
In-Reply-To: <20261206061218.114152-1-daspreetam4@gmail.com>

On Sun 2026-12-06 11:42:18, Preetam Sundar Das wrote:
> Add KUnit tests for num_to_str() to cover boundary conditions
> in decimal conversion, width handling and buffer validation.
> 
> Test zero conversion without width padding.
> Test space padding when the number is shorter than the
> requested width.
> Verify numbers are not truncated when their digit count
> exceeds the requested width.
> Test conversion of the maximum unsigned 64-bit value.
> Verify conversion fails when the buffer is smaller than
> the number of digits.
> Verify conversion fails when the requested width exceeds
> the buffer size.

The above blob is hard to parse. It would be better to use
an itemized list, e.g.:

  - zero conversion without width padding.
  - space padding when the number is shorter than the
    requested width.
  ...

But we actually do not need to describe these details
in the commit message. Much better would be to add these
as a comments above the related test...

> --- a/lib/tests/printf_kunit.c
> +++ b/lib/tests/printf_kunit.c
> @@ -813,6 +813,43 @@ errptr(struct kunit *kunittest)
>  #endif
>  }
>  
> +static void test_num_to_str(struct kunit *kunittest)
> +{
> +	char buf[32];
> +	int ret;
> +

The meaning of each test is not obvious. They would deserve a comment:  

	/* Zero conversion without width padding. */
> +	memset(buf, 0xa5, sizeof(buf));
> +	ret = num_to_str(buf, sizeof(buf), 0, 0);
> +	KUNIT_EXPECT_EQ(kunittest, ret, 1);
> +	KUNIT_EXPECT_EQ(kunittest, memcmp(buf, "0", 1), 0);
> +
	/*
	 * Space padding when the number is shorter than the
	 * requested width.
	 */
> +	memset(buf, 0xa5, sizeof(buf));
> +	ret = num_to_str(buf, sizeof(buf), 7, 3);
> +	KUNIT_EXPECT_EQ(kunittest, ret, 3);
> +	KUNIT_EXPECT_EQ(kunittest, memcmp(buf, "  7", 3), 0);

...

> +
> +	memset(buf, 0xa5, sizeof(buf));
> +	ret = num_to_str(buf, sizeof(buf), 12345, 3);
> +	KUNIT_EXPECT_EQ(kunittest, ret, 5);
> +	KUNIT_EXPECT_EQ(kunittest, memcmp(buf, "12345", 5), 0);
> +
> +	memset(buf, 0xa5, sizeof(buf));
> +	ret = num_to_str(buf, sizeof(buf), ~0ULL, 0);
> +	KUNIT_EXPECT_EQ(kunittest, ret, 20);
> +	KUNIT_EXPECT_EQ(kunittest,
> +			memcmp(buf, "18446744073709551615", 20), 0);
> +

The same pattern is repeated many times. It might be better to hide
this in a macro, similar to the "test" macro. Something like:

#define test_num_to_str(expect_str, expect_ret, num, width)			\
	do {									\
		char buf[32];							\
		int ret;							\
										\
		memset(buf, 0xa5, sizeof(buf));					\
		ret = num_to_str(buf, sizeof(buf), num, width);			\
		KUNIT_EXPECT_EQ(kunittest, ret, expect_ret);			\
		KUNIT_EXPECT_EQ(kunittest, memcmp(buf, expect_str, strlen(expect_str)), 0); \
	} while (0)

Then we would do something like:

	test_str_to_num("0", 0, 0, 0);
	test_str_to_num("  7", 3, 7, 3);

And the comments even won't be needed because it will be obvious
what is the input and expected output. It won't be necessary to
search for it in the maze of commands.

> +	memset(buf, 0xa5, sizeof(buf));
> +	ret = num_to_str(buf, 4, 12345, 0);
> +	KUNIT_EXPECT_EQ(kunittest, ret, 0);
> +	KUNIT_EXPECT_EQ(kunittest, buf[0], (char)0xa5);
> +
> +	memset(buf, 0xa5, sizeof(buf));
> +	ret = num_to_str(buf, 4, 1, 5);
> +	KUNIT_EXPECT_EQ(kunittest, ret, 0);
> +	KUNIT_EXPECT_EQ(kunittest, buf[0], (char)0xa5);

These would need another macro which would do something like:

#define test_num_to_str_fail(num, width, size)				\
	do {								\
		char buf[size];						\
		int ret;						\
									\
		memset(buf, 0xa5, sizeof(buf));				\
		ret = num_to_str(buf, size, num, width);		\
		KUNIT_EXPECT_EQ(kunittest, ret, 0);			\
		KUNIT_EXPECT_EQ(kunittest, buf[0], (char)0xa5);
	} while (0)

and it might be called as:

	/* Converted number overflows width. */
	test_str_to_num_fail(12345, 0, 4);
	/* Width exceeds the buffer size. */
	test_str_to_num(1, 5, 4);

> +}

Note that the above code is just a POC. It is not even compile tested.

> +
>  static int printf_suite_init(struct kunit_suite *suite)
>  {
>  	total_tests = 0;

Best Regards,
Petr
