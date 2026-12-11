Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960190;
	b=kYD8uILa8pmR5qyHUCT9h8+ktqFZ3obeICHF7hGCCv6kazk8ay7OFEXXPGY3VmbMiOGx
	 dz03zsor87s3Y2ainAQdiXlqU226ebQmPIt4Ps2iXeB5Ofp6B/CpJY9z4IIflvZdL1ss+
	 TAeUkXO+zbRki+lVPjgaq7yf6ETP2ZlfZnsJobRROviZl9nzobfuTs0moz8o3EPRz4y5t
	 x4Adj1323N84cXayMrlclAUG8iPuOxm0XuatOYzfDeOAx00xc8aX+v8m5uw4SvyQlBIth
	 Auj1ChPA0Mv3I1VGm6pfcR20zAfGd0C89NBw66Ey086l0Z6J1oCh5yJjf3mch1uYnWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=E+zXC030JW4arY4BGRX7vHM8VaFDH3hlnHmaI8rPOSI=;
	b=TVmjft0eA9mpkKzTp+pl6MP+hca9b0SJy7UcI6UWJ73TRCARviiiLqjpYgK1LN2shQA1
	 Q6TgxSWCPD4WT7/HsiPEki0Fr74bf59F+KOMxRWEorXZwXk+LIncM8PWC/ENxT6ffmDRW
	 8kpvU7iUlUO0tUEKL/72jwlbj7T5N0086BPKHlBuGqSz7TkIgKAxBBk5X/MAMPJ3JPKK9
	 G0R3WpzUYji0Oq+owQ+p9aCxvy4iwMe1JOTgdOMf8pgpC9KOzMRtyyRT9XX8wOpxbpDSw
	 ptudl2C707bxFgrcP3DYwY2/iNoYKJSs+NC5kaw+wZolEb0JBV+NtBb6SIXVqVCGXUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cshdxI5j;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0658606A31D
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0658606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cshdxI5j
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b6fc6923f7so2606237b3.3
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960189; x=1797564989; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+zXC030JW4arY4BGRX7vHM8VaFDH3hlnHmaI8rPOSI=;
        b=cshdxI5jAT9O+53kePvIYyHIMiyjoMlah+h5lieDMNmiKFQ1G4koFHemG37+EQGVbE
         /LB2X0zNpaKu0KAnEqx+WpZVvoPwN6DXELsva5qbVuigwALxmToc0XNKUfJdExeXnJPo
         5TqN6eBFUowzpSAvHN6yRENMPW17fxD6di0Tw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960189; x=1797564989;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+zXC030JW4arY4BGRX7vHM8VaFDH3hlnHmaI8rPOSI=;
        b=xGbWaK13ezZRHan+haQN7wlMvxH09XWYLecV7qR5pHMzr+juzZDtagToktba4v6ov1
         C7GwfhvQfITH6y0f3h+YqhHU/+Y3uVGeRrBpTc5d7nrjRpdXEZUbd9sbnvqapahwkVrD
         v7mtc9ZsUrA4SSWIVscYrXjOi5hH6FQwJQ5NEtg4q/ESQpclMq3EIngntJ0d+fJ5W4pf
         OZ/2SFj40ine/yStRcBvyx72tNiFyAslZRlR9zjClq8bI00nFctuqRXG3MwBKrO086y8
         yNgCylPB0AuQd0EXTcYte9td443nx11JHzfm/+8h+jCfUQ/+2a6isehTl2STz0dCKmV0
         wVJw==
X-Forwarded-Encrypted: i=1; AL+hErGIb/aLVfjOGiR6djKZoUamZ1/DlJSvmUupDVPh4Kib4J5y7CDgMLflZBspp2B7jdybOh3sObs=@lists.linux.dev
X-Gm-Message-State: APuU4Z9OUctcXQJE6tNm6rDJTuNEynptZ3FlwABW56Z6C4aTlfYDc60E
	zCjGGODOih6Z98tGP2atzIAcbKF7O8dja8nG57amKoO3Q9vVoJI3oogtlvzaLcNOOsS1L0Fp7k7
	zStY8Cwq05EIq
X-Gm-Gg: AZFdTZfG/pEIaOctCJigJzgWsMc+3d165Bse7cHu8+1uBCFkG4K5nRiAYM/wUcxuNEX
	94ENfMpi5YmYbJDhHzHCgTjAStTgePsh6C4oitDnmmVK1/aY40kGsMTIbIqZB3sa0XLikWOS07M
	hJU6zdfTCNzYDjZ7CQ4SCjzmLkBfrBfNeHCOglhXy8fRsyEcwZKYIe7n0hkLdvZvliVxIU4Svpi
	hmXkVzAF/wgrZQ2fWu3x6L54QwjxHPohoRdjVIrYeK+a0brczictD0l/NvRcsBlaGY0wu2klnq6
	rwFXZY2ivk1z3dvu2/loIpHD/M5nW6G3p264/1GbO0Kd3oeRcb5CH1SJO8VIYraHvhckCcmJEZH
	QD2KAPTO0tZILLYFhHmJUN2b9gTw602Q/UFjFs/KKEIgiWwsJwKZOMeo+z+H9AnYGhBVat+WBio
	7Xu5unlogC4ea9ga0yCK1kCM9ZxFqD2cGJ82WOtL/5i69JE0zcqRBkLTuNtHCLJyYnoiMKRGOlO
	5PCVVTLPy8zqTbN3Ue8WmcLGK9t4Qo/2sj1dAng6cosIf8kxlzBsXB/dlj+zBEHIOHIYrnr/Bpw
	SDPaC36II8d00XVdOJGDHxibBxKAM0a08Jh+8zBe5Fuub2PGubw/U1liq4JOxMvQASgYL9nfCPA
	Z2/6RfNBr5MhKaLPc4lMuk4d8NSGubuUQgZPxgGEp7u1sD2/XAb+bMn2kB47cTsO3lcq0ZzCyPe
	c5LmSc4+IZk1a0rqSvHD4adIMDKS5egQz2kyEWO7LBNe7LO4CTYfmRZySmvmr7zQAHjcw3iGWRD
	yn95bfw1u26KKqHAaNlkCyXnzsyrlpzwiKUcxLl
X-Received: by 2002:a05:690c:f93:b0:8b3:5f41:3c1e with SMTP id 00721157ae682-8b75ea8082bmr7838797b3.15.1796960188987;
        Thu, 10 Dec 2026 19:36:28 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb67715sm5243647b3.13.2026.12.10.19.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:27 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:24 -0500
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
Subject: Re: [PATCH v9 15/18] printk: Deconstruct kernel.printk into discrete
 sysctl controls
In-Reply-To: <sashiko-outbox-253309@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <553fa6fcb90fbff886bcd1351187d48fdccb8ff7.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253309@kernel.org>
Message-ID: <axtvuMUugyQogC4Y@chrisdown.name>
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
>Can setting console_loglevel before restoring ignore_per_console_loglevel
>expose a transient state where consoles with a restrictive per-console
>loglevel emit messages at the raised global level?

This is the ordering from the report on patch 11 again, since the helper
is that code moved.

>Can saved_console_loglevel collide with the LOGLEVEL_DEFAULT (-1) sentinel
>and skip restoring ignore_per_console_loglevel?

And this is the -1 case from the same report. See my reply there for
both.

>Can a concurrent write to kernel.printk race with these three plain reads
>of minimum_console_loglevel and bypass console_clamp_loglevel()?

Yes. I'll read it once with READ_ONCE() in v10, as for the sysfs file in
patch 12.
