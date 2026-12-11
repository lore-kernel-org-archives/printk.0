Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960179;
	b=MvUNl/iJwxc6jOqZkS1+r5Ps3rJ56VUdeWtEpU226dYPtssqBANJNL0aARfRchvV9DMd
	 67q9e0AtHoY5W+FZsTIqxPOEbes9k0cD1pWUYKxoRrJqPzxEp7eSFbSlNek7ihRgCvS3s
	 O6A83HTl9yAIKvx1TKMhYSsB9I7AHDMekSxuCCHZwJ3yjAcQMKLeaPifYz8FJM/O1GpDk
	 dwuEoUJLk6A5sjYFZfhBQLJnpofMiGQqM72l9yf3EstAT4SXMznhHY3oLhrnFhhkAbMVj
	 x3MFJA9hFbylr5Mp8TvPgV2fxEWxbinW4YzafquwMZrHk9KWJi+QYE8LQ9QjY7yYUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=HHBabYa3LfxTgXhHM3l2Rxxv9zBySO6HFCUn2743gI4=;
	b=JHConTAV4PsXhvohvjCk3eqf7DMpwMwJb9Qm7XwdCpan4msGUdKym+Ltq11rwC5Qymh7
	 1YRUvQY+MhMuHmMDY1lOVACYsXfCw5HARuZuwGaDsdGP835GMmvWweXJx/yXTVIKG+jC6
	 IXzKPC/KyVTsjDiisBqz/rpfqcidOFECMtCWDSziffU7/d0Re5EdMzN1SAjsOnvxw57UQ
	 6JzapXzLGkqnS/Xr4cj2tXFrmQ995duZ0gGSMIfwlbgLtNbB00PGkg8IvL6ic2rpacOV2
	 5HLJq5mKfZq4kD4XmMizwvvZ0ehR13C1gZnefHFcyWE2AxzqONz9Uaf7qW9oxxpwdWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rpdYI4H4;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498B6606A327
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498B6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rpdYI4H4
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b335eeb340so5201437b3.0
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960178; x=1797564978; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HHBabYa3LfxTgXhHM3l2Rxxv9zBySO6HFCUn2743gI4=;
        b=rpdYI4H47FwyaEW1BJErAd8ZYyV9Cceh14DiqIOLh2irCgboi48EXKj6lKzkmRU1sQ
         0VvQx1xx80D0+fMSN92r3gkpkHNklaqA+htM7g9/jrvqNMlvYzT/wL/4VTM2zNDWES2u
         SP4qWHCco0jJBcmYeDmK6Ne4/PqA6WM6LkJWs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960178; x=1797564978;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHBabYa3LfxTgXhHM3l2Rxxv9zBySO6HFCUn2743gI4=;
        b=A7qsJPlWlXRPdKNWuwxLrBBzu419muAd80TpcCAIpXXx8q+1IKwqjhEubclG9RTl46
         29M4+4m2V7wRnKWzyB4lbSJ/iIdXLYwwt3UeBCXU0AXKmclEOrzbLtrVJFR57K9VH+sS
         +N42QwBiwbeqO5zj5bJkwwbhH6NgVyOnkWy2gEYFf36K1Aw+7WcayJpeVdLr+G5fbWP/
         N1GRUa5PTkl+q1G3Jr7TVGka6VcXAu9/j1rMCQYTTPvO8N0X83YWL8iHKbvXMmcOq+F+
         TYtIEpbmxK/kYeI36bIEBpbzXT3d0po6pFG7u1X7Sqwh0X30XWrlx/uKNa/xaZaCXlSj
         6zQg==
X-Forwarded-Encrypted: i=1; AL+hErEZtD4+4stU1NuKflOAz7qqrqk7w4IOGMGSPe4W8squzqQV2ftTCb6D0dgyP9/B/QIa5jX6LQc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+EvgEowwKr0QNg+VRkZcRxjhLzBqVc+fxJZ2B5Qf3L7Pc2Tuj8
	FslpEu9tWtACKtFNCJhWxdV1i6uJUFywsK2L6ND3xl5R3Dwb3ky9r1TTpp6wZwNX80o=
X-Gm-Gg: AZFdTZeQ6QmuVS2GTvaExXWAN+Ra77LcQZjHcUJh/YcZA4lXAf34l0J9uZvxIPvX4Uf
	6ho05aj9WVJCKszw9bR3TJrC4mXgtLOFXit69P5kkzQ7papxNO75aFcWPauDQlewZuLx1J9u07Y
	QeECyKXKwm9re2q5fMH4R5sClKXLBriahAEk4cIheyI0bAe2apL8gsAnMjaFvz/1mEUm7KDyBrn
	pNTD8FNEuH2XpvIPMWy3tKELJf1A2LjgRNb6x6hTP3Y8ii3DNqN6Efuiwnp3OhGVJNGw7KLZ0vy
	MHv+5TRWBapw/qArpZQN+kOa9dc7Ct7L/TVGw21Q8un5OHNkyBdcc1EXeQnoHi6hXR8EZWJsRr+
	7khW6LANwaRRUToNBPkOsRctsHcLJ1LEWyA2FQsKcmzZ0uvG2o+PTm3amwCTwYkFsaQ85IJm9lT
	oU9mHw1bjuSP2XTdu35IO39I1sw/ExmbqHx90KB7MR2uZ7KjXoM71bgKzDICMh6D5/okKRPEndO
	2LOHFhMroYIv5wPKIlrqQApKXpoVB0p4nY8+jmC54lsNLIPyFaJmDIEupA/rx+OPvkUh6yEbwB4
	CbJbz2nx0Fiw7jA2Y7eJx/dvETz2V4Q/WH+VC8sutRqUFc18VAzoA61pw6YHvuxroKVHUJ/0ZO1
	Qya2SY2FiPDseP3CZlcpJgaCl2ZcSXjBu/OPHmGnDnfnewEbqXa7odyiubPzYAv0L54Cya/8qfW
	08DMVrygMF/5NaALcLyK+7zaGkqmJ2Ur4hFgqBKez7q5L/35JfCm4oFkp8YQW0zh3ohUBWVrQOF
	bCnoMr7RHWLv7B5amY=
X-Received: by 2002:a05:690c:6e87:b0:8b7:5996:cda2 with SMTP id 00721157ae682-8b75eb2fdeemr5483837b3.101.1796960178322;
        Thu, 10 Dec 2026 19:36:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6805056520dsm671323d50.0.2026.12.10.19.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:16 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:15 -0500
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
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
In-Reply-To: <sashiko-outbox-253281@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253281@kernel.org>
Message-ID: <axtvr25gWQdwHibM@chrisdown.name>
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
>Does returning LLS_LOCAL whenever con_level > 0 break callers that set
>console_loglevel to CONSOLE_LOGLEVEL_SILENT to suppress console output?

It does for vkdb_printf(), which is the only place that does this. With
LOGGING set in kdb, a legacy console with its own loglevel can print what
kdb_msg_write() has just written to it a second time.

As far as I can see this already doesn't work for an nbcon console with a
printer thread, because the thread prints the record after vkdb_printf()
has put console_loglevel back.

Petr, John, I can think of two ways to handle it:

1. Have console_effective_loglevel() use the global loglevel when it is
   CONSOLE_LOGLEVEL_SILENT, so that 0 also silences a console with its own
   loglevel. kdb then stays as it is and the same would then go for a 0
   from loglevel=0 or kernel.printk.

2. Leave this series as it is, and give kdb a way to store a record
   without printing it, eg. a flag on the record like LOG_FORCE_CON. That
   would cover the nbcon case as well, but it's a separate piece of work.

I'd do 1 for v10 and leave 2 as a follow-up. What do you think?
