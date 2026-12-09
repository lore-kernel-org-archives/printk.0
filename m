Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837184;
	b=4K1rk/Ge1a7klRj/HJYp0jlc2btPjlN2QVfuQ9vO3qc1sQC/DhI9VaXEXBgy0BkHdnjO
	 y8zPYrn9t1SPFll2xhVF82Hr4w6Eo9VvNKk7Htmvh3ZHzSJxMySOVuUx881r7EPJxVGIQ
	 TLKOlFYT1Ju4xNiXWFXehfXv0KQJh7oRuAL9knXBh35+TvdU/FhTSYq5MIRthg+dfnJEv
	 tswkxpyZda6n/tED/bEJbeUUvAl8mUTfQPDteCKWw6+A0vN/IVvKp7omT6sTQ8jnAZ+XY
	 ygEMejU4DmlEoFMhLhizVDGeolP2T9YLX4WN5rSo7HtdqX0x5Y4a2uiA/s871r9XYuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
	b=REgGo5qk9udMa5QF12LyN2dvcPUsoJiQ1ic1BtXMCBTshKJRBRylGK//XccBU5pypEMO
	 5dWwN7Vbj+/VUSBpMzaVjkA7y/Xdec88YXPbdMacoePj3L2XRUHQE4K3YqbYX6OPflkgV
	 YhjjlU1kOwCEGM/Hsgh3cq0qh/mzq918INGOU6fiO/izDiUjxfEN0UNTkBFFhI4oufn9z
	 lwNW/9LfLrH69Oge01VoiwV/cPeXPgtA9ix8yM/k0asBKcib4tOw77pcxCSqrHXZbi+m6
	 EoA2JK8YXj9S7zyqozFOgcgDBU/dcXtJIeAofNhqCd6O1kXmo+n+aFtdLt/N8uDSxGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G+546+Z5;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4A6606A330
	for <printk@lists.linux.dev>; Wed,  9 Dec 2026 17:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G+546+Z5
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so8697645e9.2
        for <printk@lists.linux.dev>; Wed, 09 Dec 2026 09:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796837182; x=1797441982; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
        b=G+546+Z5T/NbvnEAQb4CT9Rnm1w4GjQ+hxy8n/olDACBGhEQcxYzs0PRrKcHFMaNFs
         KAX7iu1stNbuLWge1LkLXn6BCodoy0v70IkImRMRz52wyQj8JW3jKKKJz4bPDJ3p3+i9
         dnrYh6XgK5S+YkGb5wb2wj8C9tMASS/D8JY6XXP0Ui1Xj7knRvofZQQKcsPFH81a6xK2
         bHeKaN91Jh75zUUFQuDWzb79DB9X5U0Ir36Dh+bvcvcFrcOEK9YEPMG9YfMlMqskT1iC
         MurWSnY7CMe0iIFPtCZqdsp25lUb0oksNBkAI3XJdlT77LYkisa7UfjJNAqdcryaxNnv
         TxLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837182; x=1797441982;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LUJHhm6b+RFGMu8jkELmp7NUgxrFhjfoB4rzIuQIzT8=;
        b=jxNl1zIFTzqNYCgNzASGOZu9kqrngR103L8S5l8JNkQ1E+d97Me63a/QduRRn6hybx
         QSNOLcVIK4kKrli6Zttt4eomMLWBdR6GgaZ796zRZZtWbllkRPpRhHtkhU2htosJ2HNR
         teihY1flrMeXfjrwsaKTTvEthdrrXXuQpr7hjrhoPIqhzWWYKcdm0Btetk8vHPir7GBr
         W8ogzDSuorcOquapGvheh1ihAvqIk3dAM7f/biG6wC7mLZfY8Y2D3qfhYmis54aCXboJ
         HW6gkCWWNZ6KZv6qgQf+nwkdeVFUbBP3z4mCHw0K4MtQC1U0zApNmnjbd2Eu0/eISkRt
         6Xgw==
X-Forwarded-Encrypted: i=1; AL+hErF69/EZhNOoa/pe0D2DXnnLO9pNBqCO/O6LcTHSk/DdkOi8F9sT+yGMzsFU6/0kuSCcTBS6OCw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8BXo4sehWAKX+9xQYmfQPrnbCJFS7mM26rJm7GCC1hrZPQI4ZI
	gb4DqShE2jGcLVIHUOdldDJHG7vDZBw2dfsIFwYS5ktydLN+Hq2utw8IRQVR458ez/0=
X-Gm-Gg: AZFdTZdHA0Gpm3tr3zg/2Q2Gm1oXegPdSUSfwdZbDdeDSHPb/59fk99fNWDlJbn2g+k
	GgOS04IBCvUPzgoRasEeAW0QzQf/HmLkZVdT8AyfdstYCRG303IBt01Yx4sBqtUVQv1+Kuhcnhj
	NyGewTzjpCLi67OKwSK9tkuIyxc6vh9RCXkWM6Nz6qZGhslctxUfBrfu13jUQHzjEybMQjHDGi3
	LK8yuG+gDRFC+juRIVL+27KbbKPrabp/sShui2uZFIDq99+b+uxQNRXwyhaefQbHC4N7uZ/CmKe
	lMu2vUNyX6+XlksuFOyEJMFSWLcHGC7laNg6ahUDd8CPZjRkUgpL7SpvU9NsSlXCLn8LuNtppr6
	MFDWj7IQ3rEsIRJ8/jYq5ZEylOpyaEMAvHDohQ7xBCYG/gI4OBGCFwPTuiwo6SZ4n/dC7j+gjz1
	Ey1jbcMSUEMUSO+amgn0klgVLu1U8+Pb25OyhXEtk8hta6FZUR7iyxomNg3RbxSgDWNbpNAZnss
	SGSxy/vSlUQGKLn391nGTzbudpsLcbe66zynNfK3MRttUjRqJ71+b2yNko99jDWvj8OU4FMjqOK
	ePFYZagVI0aI/8ofXAQ=
X-Received: by 2002:a05:600c:8b6c:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bc0ed5295bmr63830265e9.20.1796837182651;
        Wed, 09 Dec 2026 09:26:22 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19fe9e3esm2590545e9.11.2026.12.09.09.26.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:26:22 -0800 (PST)
Date: Wed, 9 Dec 2026 18:26:19 +0100
From: Petr Mladek <pmladek@suse.com>
To: Eliav Farber <farbere@amazon.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] serial: core: Don't spin for nbcon ownership with the
 port lock held
Message-ID: <axmPO4BD95aaZC1v@pathway>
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

Makes sense:

Reviewed-by: Petr Mladek <pmladek@suse.com>

Now, the question is how to get this patch into the mainline.

I could take it via the printk tree like I did with the original
commit 4126f149c48b ("serial: core: Acquire nbcon context in
port->lock wrapper").

But it touches serial core code so that it would be nice to
get at least an ack from some serial core code maintainer.
I am going to wait few more days...

Best Regards,
Petr
