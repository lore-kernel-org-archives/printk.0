Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191335;
	b=5fY1j/arxJHX94k7Msvmg7RyT1gCwHqq0idkXWO3JDfQvhfj8G7OVTcz9dAyTPCjhxcm
	 dtUCWrmMY1Mj4xzez7aCTzcMi2hLEPloQ4weym3P+eABw/7Lc1Pho75s1dlTsyfU/+5Xj
	 5BcaMVoNhYsyirulbrpEtXlxh/VAAJwobyQ7pLM/qE66pvVljDO862AZa/Vr9o/AjGCLs
	 Gif0Xu63UtOmR10XeJWopR9KljnS7yzhLYdXiWC7AvLtTJEJJ0YTiUClkRSVQn5dVvYJM
	 Vw2g+E3MXEI03dogm984fa/+5W/qfim6FVehgj6uRzrE2d26YS1GwziyoMxOKkHgoOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191335;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=e7LUnDhf208eLGnElm/xQ+iDiKDozVjf2xQmWgZ9DO4=;
	b=2u3TG2VBMFddBTeWi5Hkjmk6q3XqBxvEgghveRfU1en8aPhmR/sp56r06AOAoyPxzAbi
	 SvddmzRfqhjZYJETzJofNNgXSoNbM3+hlEZAa571qpXkwcVkULpr59mlxVin98PPbW5my
	 jH0B4T67R2D8O9gRQ0N2G+PQX0l2obiFjSow0wR5/p2uUfVD2PW9vT04YBo1YHw3qcXIX
	 f5nVE5Gpv9eEOv2qrk4BHfPckMCLeIbbdOmXxN/+M32yWeNoGg5/RVN4Y7t3ousSnjOsp
	 B35d27KNYDu+OJVgD1wD0Ml8ZPPwyMwDH34Gt1n1GAki4db7y5Ccpkkp2K9jd+zzvog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UwXK57le;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6gUzz3uO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8285606A31D;
	Sun, 13 Dec 2026 19:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8285606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UwXK57le;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6gUzz3uO
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797191332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e7LUnDhf208eLGnElm/xQ+iDiKDozVjf2xQmWgZ9DO4=;
	b=UwXK57leXYdLR+dqnuQ6CqWZ60tX2A0l8mJmtIkCbKU24YxFiEEFIPKMT1msyTHO1rDKy+
	wwJ1ayo/wSNJYl5ajwjaEPyr0s6iRDx3pP1hmCWacBOt5gZNLc+v89qkxxRQ4jwcYQGXoN
	jNFtfFfFr7EYKtoS/tQ7rPqwKrzNTmYpg2+qPMqqHMRpEhAIPJ2/SjWdbrrdoon5i6tfuZ
	IjmNm++rYmmy56YwMXr3Axpx5B+utig6TS3pJGv0gl9/RNWJZZuoA3INikpBjY/QnBjZGL
	Y1z3iSCY6RQ0x/jSNsn9BHmoU0xRCtq35KCEX6WAD0+FEhWeYNN9GBefJsNHIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797191332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=e7LUnDhf208eLGnElm/xQ+iDiKDozVjf2xQmWgZ9DO4=;
	b=6gUzz3uO3Yiu+qY0QwqFsk8Qb515c/akMP9o8sFWRdtSDrCslVyM7Z4vhBPVK1MJd5NJ+v
	erswZmD/3Dhy98Bg==
To: Petr Mladek <pmladek@suse.com>, Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, Geert
 Uytterhoeven <geert@linux-m68k.org>, Tony Lindgren
 <tony.lindgren@linux.intel.com>, kernel-team@fb.com, Joel Granados
 <joel.granados@kernel.org>, printk@lists.linux.dev, Breno Leitao
 <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
In-Reply-To: <axwm0OuMqe9xqXSc@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org> <axtvrdTnNAbibY6V@chrisdown.name>
 <axwm0OuMqe9xqXSc@pathway>
Date: Sun, 13 Dec 2026 20:54:51 +0106
Message-ID: <87bj6p9d24.fsf@jogness.linutronix.de>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-11, Petr Mladek <pmladek@suse.com> wrote:
>> Petr, John, the callers pass the effective loglevel because of the
>> discussion on v6 [0], so I'd like your view before changing it. As far as
>> I can see the choices are:
>> 
>> 1. Petr's first variant from [0]: pass con->level, and have
>>    printk_get_next_message() work out the effective loglevel after
>>    prb_read_valid(), with a special value for devkmsg_read(). Patch 10
>>    already reads console_loglevel there for the sysrq records.
>> 
>> 2. Keep passing the effective loglevel, and accept that a record stored
>>    while a loglevel changes may be checked against the old one.
>> 
>> I'd go with 1, but please do tell me if you'd rather keep
>> printk_get_next_message() away from the per-console level.
>
> I think about 3rd solution and passing struct console *con
> in printk_get_next_message() instead. devkmsg_read() would
> pass NULL which would mean no-suppress.

The call paths leading up to printk_get_next_message() are quite
complex. And even printk_get_next_message() is quite complex. My concern
about passing struct console is that there may by temptations to
conflate the pre-printk_get_next_message() preparation with the actual
work of retrieving a message. In the referenced v6, we saw a little bit
of that happening, which is what triggered my objection.

If we can strictly limit @con usage to determining suppression, then I
agree that passing @con into printk_get_next_message() makes sense. And
a NULL for no-suppression is an appropriate solution. But please let us
document that it is _only_ allowed to be used for suppression. I even
suggest having @con passed on to suppress_message_printing() and never
touched by printk_get_next_message().

John

>> [0]: https://lore.kernel.org/r/Zz3P_vDLiNNCLCQR@pathway.suse.cz
