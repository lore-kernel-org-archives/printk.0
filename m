Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553760;
	b=lbKjDjOgY7JMqmfRFlje8wEty70kvjqdp2f972JsD2psVXasvx3GZvbSvkSp6T7vILKN
	 e1l+yUw1cFjPCpOGBSV5S/FWzf2YQFxB59jfNhE53jL/SE6cfnIVewD1xvZkigDCfel8B
	 gM8MO5JSTxouK440hyt0YFvvbDCxranF3xECRQpSr2XriJsHM5qMfssebZi+OCoLfkJ8h
	 m8N771EAF0L6dCRlVgt721dncYyjUaJkuYj1qxSjsijfeXolKt2etwxgRvrjSj3neDvUK
	 MHhb2IyHjjd5oR9WxyxP+NqMuBJXyp4l6zPqSzz0aDJN9sbZo2fh2mlP8NMrqsZWAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553760;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=zHZHGZGzZq6tanjT57k/tS+Orn5X9pYaVcMz0ruGv2Q=;
	b=eeFXZGoni0gLQkbYrDDySA9lr7t32Ev/2pFOqR8AXehCOWMnPw+26nzUTfGaQs1XL6mZ
	 WoeHNRcwgeV1aQnBZr8uU7evRprJNSr5OCP/Fplv8HQuINtQ0cRLuPS09EL3CfFqpMksd
	 M8UyqdzzkAYe6/eTpZJ6oK+j2bmYk5rhZLQMAnXpjwlIDAXrHQU6nnvtPMxA5jOZslXGf
	 KVJg1WzQ2iwKgk9Z4ZOB0fHVlvanXVDkOXJMTi9DEoXR5VPBfRt2REJRqNL+Q8R2quiOC
	 xzAvya00vsjl3dRQk7cfStD77r2zoxIN3LFFjEB5tT58v5VQ9tjuuL2XvKb2MGTr0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BirzQhKZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="o/r/HGeF";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8110A606A31F
	for <printk@lists.linux.dev>; Tue, 29 Dec 2026 14:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8110A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BirzQhKZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=o/r/HGeF
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798553751;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zHZHGZGzZq6tanjT57k/tS+Orn5X9pYaVcMz0ruGv2Q=;
	b=BirzQhKZELsJwH+1HuTJ1g8giXOpDt7LD8Q6xPUjlrJ5/huTTlWlJ419eZxFnbABDwizxd
	6vCQND1DE1wzV9MkEPMYl4idU3QLRRvBbi+4T/HSuWj90t0ZzKWtmKF1RAxOUpfbeZgVOm
	akDhu9/LGf8YVzXCOaeP0RYEUXzYFwAdijxUPf5+K6chrIFMnJi2k3/7jG4AKhrYRzICYa
	CqsuTMj0Tjv8OpmlSv9X77RKawxqO/UZ5OEgKhzSQeYzVRAxZaD4cbspr+Tf48GdHKLC+O
	pp7OYLtIH3lLL2CUwSJApykT/V7TYvEGklkaA5lT+QWCDAjiYirwr78sNLiQmQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798553751;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zHZHGZGzZq6tanjT57k/tS+Orn5X9pYaVcMz0ruGv2Q=;
	b=o/r/HGeFcRurR4NmqcEmeH6g7Re7HF+GyUoWMEETENzMYir+X7nJOEnJ6NK5A9U9v13jAp
	isNGiTSrIG33q1Bw==
To: Imre Kaloz <kaloz@kernel.org>, Petr Mladek <pmladek@suse.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, printk@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] printk: Don't warn about the flush type on !PRINTK
In-Reply-To: <20261229124709.22503-1-kaloz@kernel.org>
References: <20261229124709.22503-1-kaloz@kernel.org>
Date: Tue, 29 Dec 2026 15:21:50 +0106
Message-ID: <87o6a4p3zd.fsf@jogness.linutronix.de>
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

On 2026-12-29, Imre Kaloz <kaloz@kernel.org> wrote:
> With CONFIG_PRINTK=n, nbcon_get_default_prio() always returns
> NBCON_PRIO_NONE, so every console_unlock() ends up in the WARN_ON_ONCE()
> of the default case in printk_get_console_flush_type(). With CONFIG_BUG=y
> the kernel is then tainted after boot, or panics with panic_on_warn=1,
> without any text in either case.
>
> Return early from the helper and leave all flush methods unset, as the
> default case does. Returning NBCON_PRIO_NORMAL from the stub would
> silence the warning too, but would send console_unlock() through a flush
> loop which has nothing to print.
>
> Fixes: 6690d6b52726 ("printk: Add helper for flush type logic")
> Cc: stable@vger.kernel.org
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

Reviewed-by: John Ogness <john.ogness@linutronix.de>
