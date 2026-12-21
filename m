Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866200;
	b=ggXb702V0sUJf93MLmiChpxdeAMCeY+UVwbvmPshXdjo1S3ZNXykG7dNa2tuhGZD6oSE
	 CMogAJPkSDB0bbexXE+okwCr4tN5Hb7hp5QKa7+4AepmalIqLlJxX3HtNh8MX1xMaASuk
	 ASpaiI5ompXWi06uJjLWWZhr1PZikicsMyQXaSSlTio29qtKNkFtruHC5q9MNq/0CIzxs
	 vT/NgkdkGtuIKpe+/ejmeHuHzezV39fvN6Vs4jUk5AsZqn5v4KyRlivjLjqLMi7xW3mY2
	 uoJoov7yY7xWTjH0myBjF/ePqT7H73fBOkUeKBGE9NWMPwZb9gNUp7Fim7enCMPZyYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=UDn1fOMsEuphN9gA/kVdAjxl8H8/wLkuoG9/p3NzZt0=;
	b=N64lvanQB+7vSCtNMNrwR3i+GmeBE6VhO+014mLznG8UGnnDfcLFJ7ndmztziw5Ga3D5
	 6+Kr9FUErStXxU6F890r5tTUMjfLatAzfpFGL3EcWIDUhUkzeXLSrPVBx2DiCImFuNZ1J
	 JD9JIzqhwCzTM1zaVGW3IGdjVQM4J1A+HLKjowIJpS2GCxJp9yoEdog+yB8cEZ63d+ulO
	 fJVTUsYhRibvwdOftF0WdnuD346zNZEr96ssfz2inR5ylnA1lFjRTYQRp5Pv7fLJXLrOu
	 0/daSJx/m5038I9oN3pJuJc0ocIVGu5Bj64JKZqUEjfk6NRniloINoWc/rwfXTA8Orw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=En3uzuYz;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097F5606A31A
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=En3uzuYz
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1406339f8f.3
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866198; x=1798470998; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UDn1fOMsEuphN9gA/kVdAjxl8H8/wLkuoG9/p3NzZt0=;
        b=En3uzuYzlr+3YHXKKeBJiouLn/0PdYnH8ihSb7YdA1YFXiVaKMcQOaBTih9Eyo1G4V
         OBG+i4diWooLQEqLO/fG6MJoleEnbAYa0f89rgKOuDYJonr7POeoSep5VpwfFF9vWI/w
         CUrDmk/FLGHrYwqvEFj7Wxwk7T5btsKiBmNrM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866198; x=1798470998;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UDn1fOMsEuphN9gA/kVdAjxl8H8/wLkuoG9/p3NzZt0=;
        b=N0E2L0z0HiGzvmUDqikBtJFbyJows8SW5xPdfM0dG/j1zWE7c03J/pa1P6FAeU03/Y
         Ghfql/WlmmLIbPPRG9503goSAHsHnUD1JPijTp4qiBaFpDOkFOJ1rOxS6jkQuSTd82FZ
         7ZwynPDFANsC0zgISQJwycZ/SD06LbH2RqpyXbeNQB4XBwto0IjKd2FJ4CotdrnTtq5z
         rFOfvlnKIYvjTX+5yPpQ3tkOgDA9Y2VSgla21SEpmVfZZNLmUG/NQsXNMw2jUplaM8NZ
         ACdcpk4MXcwK5f5bjDaqwacB1de36o7lLazOrY/DJjtO5Eb311nqNf+1lR94CsECfsp4
         FvGA==
X-Forwarded-Encrypted: i=1; AL+hErHUk0Pxz1zA3GOqkk2q5sVaBme9r7b9eIVaWDAKV17CQ0UyNt2wv8fPPlGgHTQ4zWkq70BROgc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFiY3sgJEnRSIdaAfQX01HF4epuaDbLhXmWB5i8nq9yAET8hScM
	DJ1dH7UvAaqV5LQk7uo1Kr0pIFo9qOW+Lsm124XRD4bvFLgjkzaKSJ+g/AaX7ryKhtk=
X-Gm-Gg: AZFdTZdIKzKABoIAM22Iz3sva1QIbnL0mUEjlHMq7sJfew1GdXWBLO16vrrHHvxd8IF
	13aGJ1PWG2GjIbRsVGx576CjvBr1MNM6toAEGrjFufSxbCy3CfCXc6I/H616Vf5x/PjxoqFgEI9
	L+FCQe+22KDcbZGYHCZvm9Ic6Z6Dr1rWYWT/aMadxYutBWaKDhtfRTh3uQan4kU8/lOwQgsi68e
	QqMwfuZ4cbNBX4J9G5pbuR8pDye9PK13Mx/17An4o1/5eR5iN9b7kmSx01w6iIMm/DrSbpQ1e5Z
	AmXnc9KJtPeElz4MwBnafJb0lLrsMLoLm8pwDU0Byuu9a9vl6RuB5unHESS2zk6VJjf0t0mu6Hr
	cr0Jfb9NCUNh8Q3ioNnyACW+KPDf3uJmkX4U9oHa3vSkbQkEJaJUsQBNFaxjxgD0lpUojodSgoY
	NaSTL8OJjVywIUJMiifVKQ8wNyEfoPDp96zThs1lskHTklIIQyDBIKe2bRO7/wcMOg/r6+kH5p7
	4Uo4z0E0ofew5JM4jW6CWEbjn1r9Tz4bhEt2IdzxSihaMXDr1IxbfKYuhrWK/Shbt+ad6SECrKI
	Ds5pCMGpaH9bPFDG6ICgVAeBknBdG+8N9YpojHJHNUUrWpV3jgjoABt5dObcb4FiPItCZEPveZ8
	RUq7bqTRh43UHkcl7W1clW8Ks3xWy5lU11PSIY+yUCIIQDD3U6/xlbLIET9MrtSUjX6UXN02WBH
	291LrJP3KBmVo+SqAQHUrrCFcTOe4kXZ9UxQcDvx1KrepOiU6BxwPH5ewccGO7x83fNkyxemoT3
	ODCXI95Xhn9bi6XRoYuPTROHAVvjPs=
X-Received: by 2002:a05:6000:4285:b0:48e:3697:708d with SMTP id ffacd0b85a97d-4eee103ca82mr14865960f8f.12.1797866198472;
        Mon, 21 Dec 2026 07:16:38 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15306sm14297370f8f.3.2026.12.21.07.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:37 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:36 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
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
Subject: Re: [PATCH v9 00/18] printk: console: Per-console loglevels
Message-ID: <aylC1ISoM7C5ECnq@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <ayKUJxABGgdCBE_8@pathway.suse.cz>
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
In-Reply-To: <ayKUJxABGgdCBE_8@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>It might make sense to implement this change first. I proposed
>introducing "force_minimum_loglevel" variable instead of messing
>with the global loglevel. I believe that it might help to solve
>some Sashiko complains about the related code in this patch
>series.

Sounds good, I'll do that in place of the lock patch.

>Great catch! I think that we want to do it everywhere
>console_verbose() is used. So we could do:
>-		console_loglevel = CONSOLE_LOGLEVEL_MOTORMOUTH;
>+		printk_force_console_enter();

Agreed on doing it in console_verbose(). The problem with
printk_force_console_enter() there is that nothing ever leaves that context
again :-)

From some testing and code reading, after an oops which the machine
survives or a lockdep report every later record is forced onto every
console, and dmesg -n and dmesg -D no longer have any effect. Today one can
at least lower console_loglevel again afterwards.

How about keeping the loglevel bump and setting ignore_per_console_loglevel
next to it instead? Every console then uses the raised global loglevel, and
both can be put back afterwards. That seems to work pretty nicely in my
testing.

I'd still prefer to do that on top of v10 rather than in it, but please
tell me if you'd rather have it in the series.

Thanks a lot for going through all of this!

Chris
