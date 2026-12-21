Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866195;
	b=w1hl6bOANkXHKTwGx5LJf6wX6BwyOcMGgwCWrujJY9ufaBuqC4JcypcurGuyAABEKRSM
	 f6twIGAZSUzm+fof9pI7qvfiBbwxbdq5VCr34EK6sB8T7zVs0oXmy/MTcnKhIikFT5Mtv
	 VqKSUGmKilC1yo9EWWD3e40FIl0N4AE7eIS2v5fgYjisEaUDLEOSy18fxHc7GeNgGww2m
	 LWb+Q4xbH5IdDqZD8lwvRbZXVASn/lkSIQK1iK4U24tqDS51o0r/yxr9wMlQBdT8A2a7G
	 hyK5vNswW9ey/ax11QV+cBmTJmmSmUyZadaMU9mYTwIqfcEOeXQJYIdiQ71RUupHhYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=L/RSGXVmaykhIFwqTlNw+DFA2iyb7zwXhuEVeRuZzSI=;
	b=TZyGllAgHGd0AEgZVDe1DvBrqLOeT/GWBSEqaztLit1rvWdwy8D2VxjgGjKAaOjrmAwi
	 ByeVxvBTF0YFvTawqv+1qUPPUivxGXrCLZw9k8UFocm2GY1CT/gfurhlkAAZ9pCsG5paT
	 0SRibCv4wBbyGOP5KrQpwYNIr6X0osGAXPdFDy3Ko9loJo0il6fUMZb+oh36Pn8bMg5Zz
	 ryC5s+KADWLvUjU9XVLNz3c8mvJWtkY9gHz/R2H1uoINNDxH3u1NkUKMTiFm1mqXA6lOb
	 4aXmMynIwdVhnd0rWK0pogARGTb0LNsYXKjY9t/iVWMVT+WQ2oJm3SkZ1o3czFKRVuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oCd0L+Sb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE7E606A31A
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oCd0L+Sb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso37666955e9.0
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866194; x=1798470994; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L/RSGXVmaykhIFwqTlNw+DFA2iyb7zwXhuEVeRuZzSI=;
        b=oCd0L+SbnPvnJXvhGdb0hZdxTD2ZdsjmFIx9jirKq6KKAhCEw137J9SI5bmPvNJbwV
         18uJPUWGOEM+9yi7GcaNIJUAMCbedF04G0E8eyp3g63NRyk1FxW0fOL9sfaTKLWujEeP
         2TPmPTGftTiIrTl3jGi8Af8ZO0s49kGyGOvJo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866194; x=1798470994;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L/RSGXVmaykhIFwqTlNw+DFA2iyb7zwXhuEVeRuZzSI=;
        b=LpoCOMTigWM4e5+0tNugtlXoiUAUr9idec8aRkPKUS4d1g4HPjG1efjs1CHTJVC0c5
         NA2x46kVckP/QaTf0ksZGBz3X5qfyjzAJAPaVcA/wHDwU83ZX3m6+PapXn3lg7yfYFyP
         5G4Wo1E1jfHQjpCMxPQ8WNuYGT+IdVPz7urNbN3uGu5KZlwRsJvoQuzZZ4YHWfNvROjV
         C1aGY0usL9yftN84iZmbQaE5tDzDWmhRaYKmP6DrFKUZAhkBVNs9VTO/SMAEoA24EuxE
         72q1Y/SXcUpd+LXW++WuN6KW4JQ9g5JfsaliwSuGB58YGkm/P+DtSmmZ3/S+gY4CVsDn
         xVbQ==
X-Forwarded-Encrypted: i=1; AL+hErEBfINvOma4lZAXIcF6TVfC32+sS3UE6z16pReI7SFld9w2i7TTJ0iraDjHk87VwMeSXQpF20c=@lists.linux.dev
X-Gm-Message-State: AB4q+uGW1uGlwz8x1Do9UhrBuh7peQcV7xeMVu7CZGaQtvFkDgG9YUBN
	qQv43ZpWBeHxbGOnardaHvDlvLwITdHQd6qY6ri+qBlQzcmBkMSsA75mwm4YO78eZuk=
X-Gm-Gg: AZFdTZeb57/Lpdqo7fzbKYHehNvACLltN+9ziqzp29Mx8WIQhqfwZ4mNRmEcwxuXRLf
	IvnERzq6WX7eXRLXhlMzBD5YBlJvr2kYW30YonIg37xzR4vUgqks66lAdcZe8OPbur5zN4YEAzT
	xbTX+ghvufYzolgUlqOnhW3P4D10WtaV43hxFkolANpNsE3m1KUqMQdRmz4870cKNyx29qpaaNC
	5xOknO+E4pyIGg91xl7cKkYTIPZiVKpy1vuwjieVfDQuaOtoaXfPKlnG7P1WqnMgZkTJIc/AQ01
	JTqvnqyWn+rgy6P/xxfCoUTuPuifk6lz1/JyBIOCbYwCSEh5U5NJumQhNrZoeoD2QRKmkdW+Oqe
	iUBBlhrk08rQy0aX0N98VuN76Lk8bmcyoBOC9OzH5yWG2hYHdqtx6CpjloXNWmOwmrYNCH71ycO
	puDWkga+JjBchHdBI84U5CVnKHeix5ifBmCuZwCLiZ7YZc0gV7/HgTGMCmh4cMiVNdelt7oFjMx
	OX3BXf/IwxJYVvL/BSD67gQLCE5Tk8j9zoMF99+0CKn/g0i5bqOkjFQ8AG+Z47u8HaFHVkU5wlG
	tScxzTuKBYIm2Z1MrrImR8AtMp9vQOuunPjeGp7uH1LEgwiHEOira/RyHHJEbhP3aEclcj3Cr4T
	ZrDdj5yhf9NM3wRjMsuGAQNRiqC63tn1VoAk/AT5jQtJurQss1cohI86C8EHex/OibDQWna1svF
	RL4jy3zpl4c9xpJxaoG8iefOwLSNjMuyratZ5KkD0yVPMmaVxAeUcoPF0NByf1McUSbAaQByqXV
	aq4d5GEjg==
X-Received: by 2002:a05:600c:3111:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdb25528famr133413515e9.12.1797866193669;
        Mon, 21 Dec 2026 07:16:33 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm227600465e9.12.2026.12.21.07.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:33 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:31 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <aylCz-PuTsp4Yqe8@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
 <axtvvtUrDj1iA3eX@chrisdown.name>
 <ayKNH7ysjjCKWmzb@pathway.suse.cz>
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
In-Reply-To: <ayKNH7ysjjCKWmzb@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>I prefer to keep it even for reads. It will help people to learn about
>the new interface.
>
>We could always change it later when people complains.

Ok, I'll leave it as it is then.

Thanks!

Chris
