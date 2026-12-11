Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960195;
	b=codafgZ+h2c+cMog+fsv324yjjvCP0vfk+S/lis7RSkma5Ixzr7UjcY32UGxnKVRR0v9
	 5X+T39PVPxnUIgTS3HWHypNWicc6FWnM3v1cjd3gTyjVHgW9gx+DipL9+VP7xT130m6eW
	 DReDXnWoMU1Hidse0vQpioqjFU5fwPF9OP+mUKm5uGakSe+O4z4Bzw2iKfhLYVDZAS4Kn
	 rVF90Jby5vohMJKvPTS6u/+MnqXf67sz2DDxTxrvBi+AqOA53Oeza8tnlll8SGT9RuDZ7
	 7X1wkoXaF+2yOSt5N39Fez9wls3EO3LQf3EG3s9FwMoTY3S/zXnYhYblvwioFRxRtgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=fS3FsJ5Lv7ds5Du2n33p7jEvcw8DGYrOOs/eqKs/2rk=;
	b=DN6gqAfHimFMHACgEjMVvld+iudE6HlcB5jdnVURLCYtD3XoYiM5VdFlU7VszhWjxkJA
	 9XkFKhIED0h/ustj4HjQv/LVFuvYWLukqy2MVpk0HPjKaycFMItBaDlfkVurKH/LOdn2G
	 y1SePhZnTlIHR5cRX94xqy8osWoM8TgT0u1k3dsx439i96x3bsWCxKFtoLsDOrBlY/Qdo
	 RVRUc9zlDE+gMmoEWCV3z7l9GU6j3MFrqVDselO4tUhhV2F1GPB7wMXm5A2n3s8a2n+12
	 Wu6sEcAh/T6MIwK0xCtGR5amVHy5aobQJbDYX8k3QW8fAmKhuUC9yHcMbrnw92lI1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aetsM182;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AEA606A31A
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aetsM182
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67bee1f693bso201569d50.1
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960194; x=1797564994; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fS3FsJ5Lv7ds5Du2n33p7jEvcw8DGYrOOs/eqKs/2rk=;
        b=aetsM182LFBIT+y/RHDfwkQR9qycF1BRhOwvKNZzf4DLPw2JMMia+b7c67GeOtZlmm
         fTX936bFfx3TL9CFscogskKKaaS2aPUzyPXj65SWYEaH/mWka+3TWCfzAZ2TJa5xkcHD
         FJHjnK0i3dZQnXUeqpoBPCSmOAo5Xt3lSrlaY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960194; x=1797564994;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fS3FsJ5Lv7ds5Du2n33p7jEvcw8DGYrOOs/eqKs/2rk=;
        b=vEuKAIjW8WlNryZuzOrEGWGOWt3s6v+a2zwt1y+bolq+XG7/JU3s7UEix2obpDHelf
         IVG9vJYb2n0YHPqF55DMCHT8Q13iUKH58oeLvGTPtY/WYhMzMUW0LRaMlmz7rWzhDbvS
         KpKoAVdmGg3/VhmyKq2Y8cDnPEoa/CqKtuhpsMlU/rRfGhiIeUCBxuYieoXUh4DmcyIK
         Co4JR/Xoz1PLGgO4qSbxTIpftbVUj3a8yK4gJB3eBy1qwmUe39/iW58PH8LgNk8kttuR
         VXkveUOaFsELeh3UELlbgUN7bpWcB3Pn+d2QawstN5oOCYak441DkQxNpMk3zz00NTMf
         HJ2w==
X-Forwarded-Encrypted: i=1; AL+hErG30QOGRhmAg8XCDGYeQrjiYveKaudh2XTW/YDj1f8Z3qw7SdkYqzwJkHp/Isvu4D7drh/oCTw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+dteWi4iw2qDXrnc7y7cTGZcKJPfegaK+tsCRE3uS88p6VEkzl
	8kb3NJBRjnlhxFJsto42mt4XKQgAfn6nmAcwdBpVFHDVhTpaYu7Ig2Yj/JHjVz2Spoo=
X-Gm-Gg: AZFdTZerdT5jHo1p80NkVd/2+Thu9qzWrLY2HbPiD8TG3hSXQYYtbwp5ukL8tVcXyFU
	S4A/rSA26S6Y5TdUdAhmZJyxjooLKBc3AKrPqpsmhjWOiyt6HbeiU7FmJJokCyvt4SLjCk1Yr/q
	I952Pf14rF1F8hd5CACNd5i3AefeAfIRHbsemOaPQTQE303q0WZQCjaZ92XiSrhpgHtQGsFIIsu
	Wa1c40CbitY1P9wD2RspYCvNde3bTnV0sOZhf1HJ1ZoC24RO3nj7i4E2AIYJ9KtRE3wjKkUi5yv
	x+nmG3j3MLCfZMlX/khM2jZ0AlrHsm1H713WaN9QIomvWCc2bMhXaOTWvLy3PYqs9hO4VgGCbwZ
	26uiIeGg9yepB065RLTdS//QITnt7PTy8km+SFrp85YuBzm1t892/dYk3s2abEmXdUeGQOpok+c
	i5ZCZNSCMW9w0kP3v0XYM3bZWJvjtf5gtoaQpZYVlUU/g+Da0PbVLznS8gA8NqTw/Dna67+eCMP
	gqPZgHP3ufMrQjIx+x1gQx1zO4rvaA9QwnHNPvyFuqi9VQcMZ1DvNhLE4lnhh/HGKmQrsaasWtW
	wE9UsSOXmGgL5ardWv8ZuU1MdXZDRa7cgoxrTENv+BuzYbRarm2hoM7HOA3ZWY0Sj5LWUuIM12N
	vRyG6L5W8O3zUHTd67izflDpWGfPQOr01tpFqWbXKQ/+lxcKIWO4kM7wa8qXG8CKBVKo+/JU5GL
	ncY1eTtginKbbYNHMdP0W8jdJxFXgfaFfqF5lQu0lyDCQwdYUqCfXGQgfKsJBM/XTb3YCrHaevn
	VluajayQxt5mRWcJLQ=
X-Received: by 2002:a05:690e:1918:b0:67e:64ae:90be with SMTP id 956f58d0204a3-6805014ec49mr1098573d50.66.1796960194019;
        Thu, 10 Dec 2026 19:36:34 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050a99c00sm650204d50.8.2026.12.10.19.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:32 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:30 -0500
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
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
In-Reply-To: <sashiko-outbox-253307@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
Message-ID: <axtvvtUrDj1iA3eX@chrisdown.name>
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
>Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
>fires on writes?

v8 only warned on writes. v9 warns on reads as well because Joel asked for
that [0] given that the sysctl is meant to go away entirely. It does mean
that the first sysctl -a after boot prints the warning, though, and
90f3c123247e ("panic: only warn about deprecated panic_print on write
access") went the other way for panic_print a few weeks after that
discussion, for the reason given in the report.

Joel, Petr, would you rather keep the warning on reads, or do the same as
panic_print? I think following panic_print is the safer choice, but it was
your request, so I'd like to hear what you think first.

>Should Deprecated use a dashed underline instead of tildes, or be moved
>under Tunables?  In this document tilde underlines denote level-3
>subsections, so Sphinx nests Deprecated under the preceding
>Troubleshooting section.

Yes, I'll give it a dashed underline in v10.

[0]: https://lore.kernel.org/r/cgllbp7fdjyk6lcelxpooxkwir6bp4qgvavapdvy4i2ozn4kt5@ufikgdkym7jb
