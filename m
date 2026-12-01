Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142573;
	b=rPfsT4xTGYbVJpLxsSZu9H0ZiMMUfBqtvxl8TZfyZpWArLucTaQ6xEGmvSu2Ba0DwA7+
	 gh9vFzKvqPUxeMkE/9ny8R1+PGP0bEoj3iEkKCSDCFL3uQ4yWPE+7qRAxfsKU6koKhM2Y
	 fHYvQa5CHAxfx6OQrw7vFvbe0690edY8DiiaLQLs/wkHRd25yNJbKSgNIkvoFBQkf/EjK
	 jzzIq6mhNIuzTBmB1/ILx6D3bx7wqAN6C/9ecO5aiajQp9IwtyDAQjt10///w+WGRd3Cd
	 CoZz7Zwc3Cl4cjDTuJgk1RZbv725mj4g3LyvPwUzw7S8uATyGvwueYjOehf7K7DvPFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142573;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=oV+1bw/lXG7Bp90tJ84RY/nynfSgqRfwmQ3TEXG118k=;
	b=zhnrbjUlOe9UKLJPFgGPAbB1yHkPVImd21V0zQs5E7M0rxcHC2T9X/5DDKDZU5hAZVqy
	 rqDbFj5/tRODjnxhnsNY5EpNkBgrj9rCRoI3/wAIgtwyKsvJGwSJ/+meK1FbYP+J8BEGx
	 0RgthUjOXeLj6mQVZMnUg0WUiEqwE3vbhrapxNhVG7ctLytA37GZR7Vfs8boVYHrXgZPl
	 bb05SqSOAKsq7PSz4Xt2FC87m44/fGWx5825nR8sD5Zo0/etBCBzzxWrji+p8xNlHnLSy
	 j05ueB8Rh0y/PdKkmuOZIwcK8K03+G73o8VJvFi7kVJbSquJrNtj27fQ4L8ZIMgQicw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vODsrM5B;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lumueO1M;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15B8606A33E
	for <printk@lists.linux.dev>; Tue,  1 Dec 2026 16:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15B8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vODsrM5B;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lumueO1M
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796142570;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oV+1bw/lXG7Bp90tJ84RY/nynfSgqRfwmQ3TEXG118k=;
	b=vODsrM5Bs+LbijEcvEl5MOT1/i9GXb2luL3WRO4TV+HnXAVVWmQJtKu42JIZoRKu0LpqJA
	7Nt5RF+IkoWSyHdCQggQky71d4/HaacCuFwHrD3QjwsqM5zTblDC/2/PLzCTSBxXFtvqm1
	ku2Ukp3QOVbLS03Wovy1iuTW5orMEPSHZDyHmYq5x2tczf68LPnwhji1mexPWErborXh2q
	sQZvKFM0MULpjmdsRhW0oKpX4+5J77GHMUGCgXc3O1/XfnIOvEXH7r0CzErwWj3LJR93Jp
	wiQgZ0dCRyFVrdp+BBADJbiQeAqvS8KlGYUBtdEchXd6nHhLHFXcpunG7CjJog==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796142570;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=oV+1bw/lXG7Bp90tJ84RY/nynfSgqRfwmQ3TEXG118k=;
	b=lumueO1MLRHyvqaH021bbsDrZbRxckXNI/2tW6YYnqIOIn9JAtxpeJveuSdc5Lxdt43t6U
	5So94qXIlRnHSUCg==
To: Eliav Farber <farbere@amazon.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, printk@lists.linux.dev,
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, Eliav Farber
 <farbere@amazon.com>
Subject: Re: [PATCH] serial: core: Don't spin for nbcon ownership with the
 port lock held
In-Reply-To: <20261201145819.10941-1-farbere@amazon.com>
References: <20261130155133.37435-1-farbere@amazon.com>
 <87zeuq1b6j.fsf@jogness.linutronix.de>
 <20261201145819.10941-1-farbere@amazon.com>
Date: Tue, 01 Dec 2026 17:35:30 +0106
Message-ID: <87ld696k2d.fsf@jogness.linutronix.de>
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

On 2026-12-01, Eliav Farber <farbere@amazon.com> wrote:
> If you want the trylock wrappers reused anyway, this keeps the assert
> valid and leaves the normal path on spin_lock():
>
> 	static inline void uart_port_lock(struct uart_port *up)
> 	{
> 		spin_lock(&up->lock);
> 		if (__uart_port_nbcon_try_acquire(up))
> 			return;
> 		spin_unlock(&up->lock);
>
> 		while (!uart_port_trylock(up))
> 			cpu_relax();
> 	}
>
> Which one do you want in v2?

Thanks for working out the details. My suggestion was a really bad
one. We do not want to convert spinlocks into busy-wait trylocks, even
for the nbcon case.

Your original version looks good. Sorry for the noise.

Reviewed-by: John Ogness <john.ogness@linutronix.de>
