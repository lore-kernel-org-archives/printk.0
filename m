Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897653;
	b=kqiw5IpvYNhUpxysmBr53wA5jfd/hNrSwbNb6Y3fei0PPjphdzW7VUycL9Nk56oB50tj
	 cYiHmoLG9ATYjLCAwAeflWNw06zN/Y05FsZwFSFS3XwnmH+8aaDN9Jz3Da4xRamKuXVyc
	 EzrouiVcBJbgd8AUE3T5nQOZJLoF3ysvekYyK0NGjeSQA8hE+e3nXEjQxQz4gSRhoE3B9
	 A/A8an0zliarM4l6zPqR3zYTShjSz/c6Lc19uZB4VXl60KkvJWXK7K0sZxXiQEVSE8kWe
	 MAwMIE7XAE3tCD0zqbSVUyi0v9jSRO9xtMJx/3CV6PXeaJ73VUprGLaPIl4LS35UWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
	b=aWz80xZJacfidTjVEqEcsbTnSMLAoApo4PsU49FR3qobLIsLbPxo91i2hHzGv1Z6ZaAh
	 yAkJ507zOTcnpn2B599iycdPu8QrUsIHOTaUbd+YcMn623v7BUibTLJUDK8BxzUkQW1/n
	 VZwU4fyQvS96Cjc9Z4weB738rbjdxxHWdhospZ8i52jb1aAc9y8RgeTM3p78WmHJY9mmV
	 kk5ARg1fYEXyoj3MfcKLD3fYTV8n79AP7quxCYpMjxm8J9I5TAZn5hZ0nIvlkyBpJmJ5A
	 /8tz6kL6sgj5MiFTl86S2yccSgRvCaZc+nSkw+ZeT0MEiVA/Rg1owuuHpPdwmzvT7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="AojZl/vs";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921B0606A69F
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 10:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 921B0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AojZl/vs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so1561149f8f.1
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 02:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796897651; x=1797502451; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
        b=AojZl/vs8P8wxH+++3CzHOEz8rmQb6ZncSFyAu2Z1KbX+ci2V1OvRmnbM9So8pZUoS
         J3N76cR7SpAByq3p+1EJRDaMwGWfL2FBPKyrzpv+pAyAQGpwJNdZD/SWL+F/0rDBhHnF
         FMcZLzpbhaYJJ4rFi9ZN38mK5aKTiVtDCe/H5dnwJV1BmlsOPgnh1fxPjOyjhpdre73n
         gRAYSGkxL5vMGUNFf/tJVYtckqEBpSdcioQrfXTaz80lYnFlR8lI1Ki6li2tAA83bWfC
         bIDPpQhvLDU++fo+4bOnnnnfz1y6yNGeIGtNp+6wkli0OsXncJBFtgXH+CpIjODk7bJj
         gWiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897651; x=1797502451;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9rbBfQJpLkTRtdYiyLSShbxbY5BLTaEvX4jc1/XeXU=;
        b=FCwm9uiYfgJfbeeqboKDnl4/5oMd519zfn3gyMA2o/E5s/rQKa+XD6gjNVAttBv86K
         AeROPJUGK1Y11pO6zYO1yhBB+vEAe+Z3Bcv/iYG09jRgEzBVPin5xoNjxWIG1Hc6sEqA
         FdZ3cl4fG6dfGM/VE8yYMYhPcfLFBasX5VZXCVHebP0BS51h5lUgbpobeq9tCmT9fLG4
         aguLaenymR9jVc7Zk37ToJFbLKO14JEePfAB4gghslgxDKtCf2kPCuHuwWqf5t9GAbDc
         Z2TuLNJvkV4qLXceJrntxkEwDgsao6nF5fpI3z03OTPv2rX1Nqvh4LgVmj3mTQOlq21A
         x1Jg==
X-Forwarded-Encrypted: i=1; AL+hErE+nbGC9dZh/1keq1iIHExa61kvLYOHXnDGVrLoYBUNrlH8i5lb1zJwqBtdIJp0pjAC/La1ESY=@lists.linux.dev
X-Gm-Message-State: APuU4Z9onwhdyvrJuPBGBnd5aCYtd1mTY2h5ksR+CA7M2gdCxceCCK22
	bRen0YpZ6FeYi7OHJbOB3U7GC0N5gPM+zq2S9dmBHoP34nvzHt0wrDJBAZaV0yTPo6w=
X-Gm-Gg: AZFdTZfJCk0vjtP8VLwFJml0KgyKvpot2x3kw3+hZFjoavCeHoDNPc4MF5CppQTamqB
	GAajMPqZkHH/CpBjbH42sLnIv5WL2qiIfH6NCW/ZAke3DZh9VJGt0H9n/Hn1Dbhi3uOI4j37uf1
	ROyRHyNwgH21oKU4Wn5BXGbzVgaDemuzjnLYKbNM1Qs677v0Dr4j4hxaQqRpnlaknJX1lTLUzw4
	xVliCGFfygTz/utuJCTYeJydE8Bxz/cu2x9W13ByTsynMg51+IAjY4ykpBR4OejQ97ulAWvIZ5i
	ueZijA6L2Uo+oNHRadcEu5fkKud6ks7wuTjjQ1DlS1Fczet9bcffO4oO/s550tFelZLJYIUj132
	STSTuLaMjfSU+hynNoZgCj890PH6xb+ugngML2V7wedoJYiR1NphUJdDFRVd1puKDCx2z20MCaz
	A8OXxJ0e1yMDN+fCPFOG9yz4r+1qPBEFJmCHGunYN4VIunZCikzgFimi92YCO5xmPwoh3AcefM1
	Yz3+VnyVmLBPEsDv0AFKEJjlTK3hWNAxBl9Bc7b+a7ldzvBosZoi1Xe7EF94wnB4h8I2DRG/YlI
	/BVWEESyy403b7NgEXto
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr97958265e9.14.1796897650834;
        Thu, 10 Dec 2026 02:14:10 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc20f09aa8sm12488935e9.4.2026.12.10.02.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:14:10 -0800 (PST)
Date: Thu, 10 Dec 2026 11:14:08 +0100
From: Petr Mladek <pmladek@suse.com>
To: Eliav Farber <farbere@amazon.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] serial: core: Don't spin for nbcon ownership with the
 port lock held
Message-ID: <axp7cB91IqWxMIeT@pathway>
References: <20261202092712.18975-1-farbere@amazon.com>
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
In-Reply-To: <20261202092712.18975-1-farbere@amazon.com>

On Wed 2026-12-02 09:27:12, Eliav Farber wrote:
> uart_port_lock() and its variants take the port lock and then spin until
> they own the nbcon console context, which synchronizes port->lock users
> against the write_atomic() callback. During a panic on another CPU the
> only acquire still allowed is a reacquire by the context that lost
> ownership, see commit 571c1ea91a73 ("printk: nbcon: Allow reacquire
> during panic"). The wrapper's acquire is not one, so it is always
> refused and the spin never ends.
> 
> A panic on another CPU only has to land between taking the port lock and
> acquiring ownership. The CPU is then left holding the port lock, and in
> the _irq and _irqsave cases with interrupts disabled, so it stops
> answering the stop IPI from panic(). Triggering a panic from a shell on
> the serial console reproduces this: a CPU enters the wrapper while the
> tty is transmitting and never leaves it. On an 8250 console the panic
> output slows to tens of milliseconds per character and never reaches the
> reboot.
> 
> Fix this by retrying with the port lock released and interrupts
> restored. __uart_port_using_nbcon() is re-tested on each attempt because
> the console can be unregistered while the lock is dropped. A caller that
> already has interrupts disabled still spins, but no longer holds the
> port lock.
> 
> This message and change were written with the help of an AI coding
> assistant. I reviewed everything, corrected a few things, and tested
> the result on arm64 hardware with an 8250 console.
> 
> Fixes: 4126f149c48b ("serial: core: Acquire nbcon context in port->lock wrapper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eliav Farber <farbere@amazon.com>
> Reviewed-by: John Ogness <john.ogness@linutronix.de>

JFYI, the patch has been committed into printk/linux.git,
branch for-7.5-uart-lock-fix.

Best Regards,
Petr
