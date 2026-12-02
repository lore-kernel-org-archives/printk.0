Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201731;
	b=q9kTHJshNZHLpw1rb+i/eX9PmDnaS6SnyaJVAzTml+yjygm/9KiXluYNqIIycHEa+uY5
	 z7I+sEnjI1w2cK1JgIs0TJFgAQO+cCrDfOrN5or1NIRVx8z/AMcjN2h7z+RThL2cA8jqn
	 QpYWGB28vQhGTqGBQssdPEDOB4wp48mJNClZRpvIozdGPJOA+QTDoI/fae4FHvl+LUIm4
	 6RdyUZKO+r0ItO6aRA5Yp/c2BNONFQqWku767GtD79GCMHhyw/AhjWRWn4178jgrmzVST
	 tFTlqv2blM3MdEMuL6AtMM3PRjknaYNHlspQaYx4zP7IAoYRh0VJ1mYxoPE3b+VlpEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201731;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=KfEjBSLrHZk5YnPFbYLz9ekAIpKFrK6m37WqDoxjkKw=;
	b=Zc2qJGPH+gR9n5iamyoXRPIllLQLVIYGT9zx/runr/U6ExLie/mTo0JUwMMu/GZ7jBLz
	 rNPQvr8LDwA7pJuhtG9Tb7zSQcC9ya4ajlB3+BV5fR6FRxxMNJcnrAJIirhO8CDPBLQuc
	 x5vFUi4XdEt3khvHBgPpPn51M0YfSOrI58pS41osybfqrCG7VsCk63PScIPgnHWLIXnQ9
	 pvFCR3QawrwctJPMQtrQ0y67NUyfax6K/Fc2Yx9+LYu/7ej/QMwjb7ajigXkRKmNwTz73
	 nXHsdZYuRqN8QatdNbcO2MFUoi1oUu8v7HV+KV8kIRmY1WiVERGhXS9AQTUrVycIzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DWFjgD53;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aB4cpqEr;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D427606A338
	for <printk@lists.linux.dev>; Wed,  2 Dec 2026 08:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D427606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DWFjgD53;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aB4cpqEr
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796201729;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KfEjBSLrHZk5YnPFbYLz9ekAIpKFrK6m37WqDoxjkKw=;
	b=DWFjgD53B7489cJSQercgxfFOTt+xhQX+qM/9C2SH5VGxTLVCrnUgKL9Y5Ya0dk/yYlHR5
	PmRmZmIaIOIaLRhf/L8r6fbKwwTXgrObErczgImTNfbaQz2xv3NqN3lFw7EAIHkuNtdLUx
	d1ABSqnhpKrSqzwdVcyVrCiEQtCM3Ek6bKIlr5I1yMw6pw+8feUJi+HTZXJDGK4vM4VZG/
	UW1t1VE52v+0KW8DDT3it2uSaVmtoTBDlRA+aLryaYVS6WXyZ/AjP2ivBDKC+NzZgqQ1sN
	5Hz5m6qRffuucVY9zOFRp77iU4UXSSqBM0dSWa7XrXfHZv+fpaHXUxjWKW25Lg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796201729;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KfEjBSLrHZk5YnPFbYLz9ekAIpKFrK6m37WqDoxjkKw=;
	b=aB4cpqErlAbEQiXjWV4Ue88lTcew/oM8mKBfecH+uwfSzNhG9T2yRxd67t4fVZWSZHT2ZK
	06FbyZJXO5lpl+CQ==
To: "Farber, Eliav" <farbere@amazon.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, "printk@lists.linux.dev"
 <printk@lists.linux.dev>, "linux-serial@vger.kernel.org"
 <linux-serial@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] serial: core: Don't spin for nbcon ownership with the
 port lock held
In-Reply-To: <BY3PR18MB472263F7CCC5816927BC856AC64C2@BY3PR18MB4722.namprd18.prod.outlook.com>
References: <20261130155133.37435-1-farbere@amazon.com>
 <87zeuq1b6j.fsf@jogness.linutronix.de>
 <20261201145819.10941-1-farbere@amazon.com>
 <87ld696k2d.fsf@jogness.linutronix.de>
 <BY3PR18MB472263F7CCC5816927BC856AC64C2@BY3PR18MB4722.namprd18.prod.outlook.com>
Date: Wed, 02 Dec 2026 10:01:28 +0106
Message-ID: <87v75coydb.fsf@jogness.linutronix.de>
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

On 2026-12-02, "Farber, Eliav" <farbere@amazon.com> wrote:
> Would you like me to send a v2 that fixes the commit log per your
> comments, with your Reviewed-by added? The diff is identical to v1.

I do not think it is strictly necessary.

>   uart_port_lock() and its variants take the port lock and then spin until
>   they own the nbcon console context, which synchronizes port->lock users
>   against the write_atomic() callback. During a panic on another CPU the
>   only acquire still allowed is a reacquire by the context that lost
>   ownership, see commit 571c1ea91a73 ("printk: nbcon: Allow reacquire
>   during panic"). The wrapper's acquire is not one, so it is always
>   refused and the spin never ends.
>
>   A panic on another CPU only has to land between taking the port lock and
>   acquiring ownership. The CPU is then left holding the port lock, and in
>   the _irq and _irqsave cases with interrupts disabled, so it stops
>   answering the stop IPI from panic(). Triggering a panic from a shell on
>   the serial console reproduces this: a CPU enters the wrapper while the
>   tty is transmitting and never leaves it. On an 8250 console the panic
>   output slows to tens of milliseconds per character and never reaches the
>   reboot.

This commit message provides more context, so I certainly am not against
you posting a v2 with the updated message and my tag.

John
