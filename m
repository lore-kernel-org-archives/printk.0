Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961320;
	b=u8S9X2wdUuc/CGC1VwlUKmkCnYAkbforgHhB8ezW41WfQDWFYdVJJ8RTT2UM+VY7yIs3
	 OrM77TTolbDUGktR3L96yV9YajDcqm1O7LQqZNxrCGyfbo5zYQTqhfD7vuK0h8Ba8jWWn
	 mCZW/VlAP7F+i2v7UK1wrSeB5UPTddClvqKCXtVl1iwpKIOyVEAnvTBj6u4/V59yCxB4N
	 iuPYM9wxTUtGGNSe3TQ/tXgqSKNXndQXC5g7FrUOhtEBt663Y+Apbj4b8fmRAAcu007uC
	 rxxbeuFuoZ1ob2BYT7hSLYD0nkGmfSn+2V7p5m8ug2vVNDn7amHOdSHPIY/pelLNx2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Hg4NV4BQ5Y6mNvT+hycAU0V9z82rgSDs8S0EjtJRO38=;
	b=kwE95uGaUfQB+RHN0RUHtHFFCuf1knwU+8qCcft7/mEHmCXrqES49XZ3SpQYLBKH7dTU
	 WSY8O8WIhAnYLPOj0FgZ0HoIo6GGXIceb6kMXj+MzE327M7YIXyfshh9o9ebxSJcS/8qr
	 NHwHzsjJEvWAIFnAF7NIib6CZ1rnZKWFYqcdilzAPygfhCfdOT2c/gDGofTNocVPS1Ncl
	 33q9jdRPbxYTDiuPo1qpmDCQWsFINjNexzXsWGXKZRlZEJX97faKjqKSN10gXu2pkSnZY
	 /7B1k2e3P3gncx5JixvHox8lwS/MCGnWosiw5z+hG7ddY7N/mYAzFwJqH944t5FrXWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="bWqe/DD2";
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7E1606A31A
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bWqe/DD2
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5981c4834so4778647b3.2
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796961319; x=1797566119; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hg4NV4BQ5Y6mNvT+hycAU0V9z82rgSDs8S0EjtJRO38=;
        b=bWqe/DD2ra6Z+101JdLpGujjSGvohx/3doBUSNpSKNuOybQvGCodKuwa9fjY76Blby
         oW+Exe4PDulMLY3bas9KyTr62VI1oizKB3SovCcXJc2DGYXAFHduwHK64fEjXt7D0r2d
         Ql2Hbb7uEcfc4Ztfc7FbbO8wRBP+BG3ecQg24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961319; x=1797566119;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hg4NV4BQ5Y6mNvT+hycAU0V9z82rgSDs8S0EjtJRO38=;
        b=no44z4nUT1uuwLbP3wp6IP0T7S8puSdNiLBr8kE4paK2Epx16VcC/m4UZsEXR9gVqb
         YwepFqp22jedH4pYp1XA259Fafzu9sVXWqoMu3/4A0xRvMLb7Ov7gjKf8dWE2hIiSWHd
         3B2JHmc0iGrbdlqm7xzUI7AaQuFdXdLWvGS0Nc6F5CYuUmgLKLZo1JStSObxGyEleEgu
         E6R8U8cVlb1M31qTQF7X7YCZs4p6tiV444q2Q8EJqaDAJVpCaaDb0tzPTEtGuEiM42Ay
         +mr+GGYqOTMq/3yiGdJYqFdapli4p++4Vhw456TGzVyMEy9zIqb5Nw7mbdYEkpZI1gTY
         1fsw==
X-Forwarded-Encrypted: i=1; AL+hErF7yZVCPKuENaZzxyfl1gfVFCIM/FrPZ/4iUXmzAElDf8+81vUntjh4cE02wOXUK9EjJqnTS38=@lists.linux.dev
X-Gm-Message-State: APuU4Z8F4IVpQWmvAuZ1wq/PvS6PAuKCvDpGZtMVGx5zA8sTj5OYRG5S
	kalx+aSBUG2n01ZOVoYJrt9iYHlubCXmX1dUMUO9B4NTVjOtcFMPJ/m/lucGAvmtXZE=
X-Gm-Gg: AZFdTZfBI6IQKBiSsiUeHLWhYRMZT0kUfB1I6MeeW2i6GkIQ8VCezkByYPzSRfAxcdB
	2pIf49MDfU5hdKRr6zgnYXZTuqwCO4GhaHW3cbwkhPpV9ETnxGmFXWJrw46TelN4Sk0WJodaQyd
	vzaL0SzgSc4O4yUkP37qzNZRlzhvTUBbLEJUtrNj6mRn6Fh0ivwDgkgFlLcCcfNgVfjjzN8GVJA
	Q3UBh4UCyCZs3UO6pFOm72viIRgup/4JiKNqLifxofjtkVWWB8JAUVyJ1KvfXx8hMblPlju3D+G
	Ys9Fh4+lZrkJwJwPh++Pv2Zf5M4+uEZFX4rL3ZhqhdQ2Xqggquf1u00K6odm5wxsdStrzoDVEKT
	sILgFdZetpMtP3c49XuSuSqbdHe+XEpeHVmEhuxpWjJdUcFC0FrtyynodmE6qxGdMGUgyVFhLW6
	QfFs0CO3U8G6EkhW30Acgl+epM+N5Ep1o9RamYZlpg0qaUQLlZ3DOgIZQ9T8SttAwBWJP8ILdhZ
	Nr6sYTbNFK3nfE0jBsGwoy/5sGzfyXDMPwLV8xx15ccTJIbpv6S3C1urD7UA6O+dj1iLzgdyaHA
	Sc6a0ecHzgguj8hlGzpTjFwJlhkFPoQisk0V7v92tFd7JRx0i+6gsGdXQzq7Cr87DXgpG3XDiiD
	XIJr4iStJhG/Z3Fd0L2jzLWDM/vFouk8HZ3NpTvP9kbf7Jd+JSXyZoH3NEAe7pKDrW5XTqAnwcZ
	VrM8OZYTCyqAwbbDfnokn0tpnfkBJCNquB622/q4y7bEs5ZhAmDvHxGNBaPYjDM73bbUcu/4L3F
	MS8ovI63I5X6kHz9JY=
X-Received: by 2002:a05:690e:4087:b0:679:932e:6bac with SMTP id 956f58d0204a3-680502342e5mr1006610d50.105.1796961318924;
        Thu, 10 Dec 2026 19:55:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b94273sm667277d50.19.2026.12.10.19.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:55:17 -0800 (PST)
Date: Thu, 10 Dec 2026 22:55:14 -0500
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
Subject: Re: [PATCH v9 14/18] printk: Support setting initial console loglevel
 via console= on cmdline
In-Reply-To: <sashiko-outbox-253313@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253313@kernel.org>
Message-ID: <axt0IsJAYH38hv8E@chrisdown.name>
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
>Does adding loglevel:<N> to the ttyS console= options format break the
>earlycon console=uart[8250] alias?

Yes, it looks like it. earlycon gets the string before console_setup()
strips the option.

Let me rethink this for v10.

>Can resetting found = false here leave an overlong loglevel option
>unstripped in options?

Yes, also needs fixing for v10.

>What happens if a single console= stanza specifies loglevel more than
>once, such as console=ttyS0,9600,loglevel:3,loglevel:5?

In v10 I'll strip every loglevel option whether or not its value is usable,
and the last valid one will win.
