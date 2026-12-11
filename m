Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960186;
	b=FBoFJJPVfek2xrwW8SYGZYeHp2jTv8UM21ZWWc7M48DvfR8cpF1qHZoUP5AD4Kp05Hoj
	 fBTr/M5vYl322KIvGtrCU82xARG+J0T75zzt8Cx9DWsPlVJIZhuurlbKwicNtwtvHkuXk
	 mC3cvopj2ITbbH5dWpf8SjydYQ84TJDZF0JYi4E3gl9ebTzFpYaNUtBtTVbxvIu5JPQi0
	 WiciB5OkCT3UvlMvygP3yy4moOhYmKU7lvfBqvDnVeW1Ajs8TbOCUPsQfEpaMqzvKLFyF
	 MjQh3/c8o6k3vz5I7bj+kDY8IktJgP6BFaIT0sk31b+b4uh9GAKE/hdhrNxFyOsFZAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=gEXKJi1r4q/WNdhVf+U/EqVZTtBRM0FCxEI+o+VO6gc=;
	b=afaGPhzQpAhFuOZ+l3TbbinkNd4PTiD8VsQUR8j/hfPH3o1YRK1uDO7PUOa4hU7CPvnb
	 vdAfWkgkFkSfpW+Unkxr9/h3BoK6Hs7PTgnNKdK4EDUZoFe/8c86lL+QCTpNtAv4CQVE6
	 3Xvy4V78tBbNkIniDSjK27dURhHmJa6MXJV8qfoHzRL8fKYPGvT6k6K9Xv4o5VxQt+L0Y
	 CqheXc+FZ+oUYorRBJ2UafuZ4da3gNVMjpdl6EcC1Bo51BoJD931jTXZ13TbwIXLdswqB
	 OkNVvrLGe6quslbxkaOd+pyXQIR1HWBK5/x7bYOrRmXu0aRpLY9dr6u/czHypRA74Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jauyyrkr;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97732606A325
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97732606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jauyyrkr
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b595601695so4451487b3.3
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960184; x=1797564984; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gEXKJi1r4q/WNdhVf+U/EqVZTtBRM0FCxEI+o+VO6gc=;
        b=jauyyrkr1wwG2J449WAHDuSQjM2hEA3tGCZTNDMt8ErG71BHqE/4Tq1voyFSHfROrB
         MUwbqx5kuMfQogWVNH0bmlvyjkc2FdRdgUEvCV0+bAc9/5/4W0B9/ULUhYJpvE6k6h3U
         Zf9xCloHBBkwxQnHqmD3W0fkHXQTJyLxCewaA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960184; x=1797564984;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gEXKJi1r4q/WNdhVf+U/EqVZTtBRM0FCxEI+o+VO6gc=;
        b=nEjOLM3vr+nQluRkycb6oRkmfTddlOwPDrWZTplVyI3B/Gdec3FpC8SWUV9di7syBD
         SJ8KI77O6ZuqLqlsuYzmiTcMiNDolM7UPJL9pvxpUoZvH+n9GLfpU0lGhXuEMvzblMHJ
         aZ+LAe83TQOxgrX8/+xLzeNyJF4WbXcyDxDkGQJppvo5wt5+1+LzDgT8BoVPVWc6v2Wj
         r4SvNZaRyzU3/UpL1Ge6tcvnEYVf4zNJLfEzidpEjr4dUZ3iXU6jxjvI1aqTpN8RrYOy
         /9Ocht4xXktQlIwr6Xx0KAuTpqox4y9WNbafD2fMT4iQu0O4RogCtHsBcvG/LgVcogMd
         tzxw==
X-Forwarded-Encrypted: i=1; AL+hErH3jX9FDVayEegAS19IAUkqvgmQmV0/ET0Dhd0gQMvfJjvbg6CHPu4/EEU7pJA3XCbYansH7bw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/MxDOLzR15D6wYDBue3sFOVTDvVjvnnRiHALXt4lQTDuK4V5+k
	69/pazeGkOe9saG9AZIOicg97oKm899qsDzd1YT/vlhYOY+9zI+QuZ0vH6joJuSXFDw=
X-Gm-Gg: AZFdTZehGD9qybjZwHKt+ZvdkUMMWiqRDRKyprbQUNIirP7qDWllbNyBEyBH9Ny9tAg
	21CU67EbV0pk+gISVNfbBa/TI1kCnk797oy+RCDqF+DWQI4nOwkWtmGojXzdXMad/44Jv40h8Qh
	+hBZwTUqRErKm4FUcRw+YvU6izHL02sIex+jhHUgsyhYIKdYVrdhPK4AKPM9HbKRWFtmgA883oG
	CWo7KJ2F7RaPGi3zwAFCZZY5Z3pzkf3NJJvYE+TWJVcHQuVeet8Bqp3JNelfgPHvsvGneIkAf7P
	s5q9iemNDVWhfiK68pfJUZ98TzWFpC+FNIUpHdptVm2cuJXNMqnVmQVfF21J+jJ/0xgL7l5/SWq
	2QY59PW2CDSftrHa8pr3aDS2MATiSinHXQGm4fIyQZj0P7gkxey78p05JKPFDHEntOCEaqHzM2e
	6qwek2xpVNff15+OaSc+Ehm0OGa45FzMFONrvRdB/cmOo+87AYZCZxPVl6OaopncEZ1hxAOQKjQ
	GtIGlnXbKljBB1BZb1MGirODjTm0WM36YE1jgdSh74XhnlKGwnTiw23QNjFw+O+znBsocFWhd6p
	pfzmf/ditazUZlo5iNKBhvKspvhOHTSqKAL/Vj2JgF5cEvX/aJkUVD170jV/cf1hEPAeWPp+T0N
	t1j7Z4fwh48KIwXMHF0B8lqaEJGVNrvndRRcDLtgJak0PrPRYvgaaGhLQF9/K7HwIg53ldfUFj/
	hhrGIuSXTA5doSbLuo240/dBVLYj9O1z71sCmcRMe1EjJljoLLH/2hk0UBKfjcay/wv4btdKfEz
	DyeN1JkJivmQjgzIDg=
X-Received: by 2002:a05:690e:14c7:b0:680:175a:bdf6 with SMTP id 956f58d0204a3-680501f3365mr782010d50.152.1796960184392;
        Thu, 10 Dec 2026 19:36:24 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebc71adsm5159797b3.29.2026.12.10.19.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:23 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:22 -0500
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
Subject: Re: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
In-Reply-To: <sashiko-outbox-253279@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253279@kernel.org>
Message-ID: <axtvtjQxUHF5bwpK@chrisdown.name>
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
>Can saved_ignore_per_console_loglevel hold a stale true value when
>saved_ignore_per_console_loglevel_forced is set?

Yes, I can reproduce that. Will fix that.

>Should ignore_per_console_loglevel be restored before raising
>console_loglevel?

Yes, that order is better.

>Can this pr_warn_once() fire on rejected calls and miss valid ones after
>SYSLOG_ACTION_CONSOLE_OFF?

Yes, the check belongs after the level is validated and the override is
restored.

>Can ignore_per_console_loglevel get stuck enabled when console_loglevel
>is -1 (LOGLEVEL_DEFAULT) before SYSLOG_ACTION_CONSOLE_OFF?

Also yes, although one has to write -1 to kernel.printk first, and
CONSOLE_ON doesn't put that console_loglevel back either, with or without
this series.

For now I'll keep the saved state with the above fixed.

[0]: https://lore.kernel.org/r/axhNCyVB6UzOxJe9@pathway.suse.cz
