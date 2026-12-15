Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339670;
	b=w0vheTLDlWLqjSgc7qjRzEgBy45jT1s4/yBaHd09rySz1B5iX31m7jruxOW0a8SVLCH5
	 eZLypDTjQ1fGvbRfhnO9nmqhEY7J4++W0gwWNSIHXfHcq0wVcNQhDKU0hephPBRBgxuW2
	 xf0ORW0L9ORZUMcR7BLgOWG/ao3/ojlH6CjjgeYO1+AVOfhnpy/MTDEmmHIkcdNQTg+O5
	 +OGEq9oS1Et3BJDk2R2PTCxYSjnhjzq0gTNLovBum8e9W7ItewktjpV35PlZYioHHlMWD
	 a128+HZ4R8FwCYGX64lYyXEtbavUyB9aZqkXqUArGV488cDh48jqGw7kFva2CDIImHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=II7YcOjGAY63NO3s2oBax+gDmewnntP5aWOOa0yNnJI=;
	b=D9KgE+BlUds9s5wD500hAppdbp5/r4VCx0Gag8LARDkSlERvJoaUIbuqYraB5r5w5XVk
	 xbtOIdZTMRvqcHtoDqyFuynMPPUgaYdc0V8twY6fDSbzm/nhtGUJ1AfgpunV46nUUAU27
	 +SOvZKJqpVXy24zbC6tVQdxTC7u7on3tT5+TG8lwKB4afmJFhyg16yIe0FBbkngdiaC3h
	 lQmofUiJceolDfKqDeA8FCs4vwhKCmKoVE0yt6l7vmC1+0L31dxYmx2MQUMCunIdLSVy4
	 RQfiFcneunwbzrmMSrRl+vfocATCQxazyasozTa59GZq4kvwkeY8oKS0mtuf2JNBppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XDHXSasv;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EA1606A31D
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 13:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XDHXSasv
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so493996f8f.3
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 05:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797339668; x=1797944468; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=II7YcOjGAY63NO3s2oBax+gDmewnntP5aWOOa0yNnJI=;
        b=XDHXSasv41PSPMyr8swAI/RMlXX9vHyTiA7gXfuSfJW/hhtbaUWQtVgYVZioOC3j2X
         PJ6XpnGCe8M8Xn/oN9HrcDEJt9Tpa49x+KOiuB23t1/d4jCCl9q4AlOBIGZ913MHNEZi
         f1qt81WIOAm3gKDmY1z5+Nz2y21ArrVS+som4RGcLgGQXDXXk6Do4yaS4MLvQcRBclsv
         K4QErNC5qCzwd1Bgjj/IJynBbD1jVhBR5APXVeIkjq+O7+HJTHINR55brL42xdrqlp2x
         dg2ViXntaL8WkncEo0/ylxSzbZYCHJOJY/L8gYvX1dbCSAiKJTk+t6ZKtlSRAXzLkjs2
         CXag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339668; x=1797944468;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=II7YcOjGAY63NO3s2oBax+gDmewnntP5aWOOa0yNnJI=;
        b=zcd7c0/M+LUoHQfwFPTt6ph/phZV88wl7mySRhNClYLlgQ0kfWdXGSHx60Syy7kB5U
         6HNCQAZrjAEJo1UHc4Ohq9AHbbCxYy90VJijKn+yWmCXI7BoJwCPh9i12hP3I7jljgQa
         yGgZQKLSVBERY5DzxAAHTGeM/g4POR6i+OpyLJKcgdAsY2jGEnLxykTSfIo8pJ0tKnRM
         idVmWR4BRcT9FB47sc0eFNnTfU9HMZoOrkhdG9mQBWUh70k0hP+mhtjXqaN2DQa5Fdso
         9ilfMa7JkOPOAmNN3ZnY1I+77gPxwNMVjf6kesKqgabV8MzY/GQc7pot2vcldGrFNqDG
         SGqQ==
X-Forwarded-Encrypted: i=1; AL+hErFySOx7bn9SJxcB3nRPueKuNzX6VvPEwejBD/cglDkJTpHTTTlUWF2M8gPu2OYE8vAyCQeC1Ok=@lists.linux.dev
X-Gm-Message-State: AB4q+uGb/AJSbBfriFJP4uqc7TXLVNdjQevbrda+NVxqA1plEaQoTSrJ
	9PE7Wze7GSY2yWCYZToceIOprmoipw1LqDU3KE3Bo9QWmGuz8vohjv7borCwmXUWQxc=
X-Gm-Gg: AZFdTZdILo9CIDz+Eaj8iBMmBGicerAgXkvc/P23+VNe6td6cqU3w1IXGd4nQWz60ga
	y038MlijhlsfdpBTeN9DAok1jngU2EIaap3cZp+FP5dt4qGZX6I7ZxZo5AKGh6Y76DNjkyDSmfm
	KIdi/iXAojZ/9Jfzg+YMbYmLByhl/CsraEK27VZroSgBI8BsfHWDvvHkKNzNCjNJDpP3dW4kYPQ
	H9pYVfBVr01uNkwRU4n80/qPTepn+qWlI3bwuJPMGh5yD7zAMw005rPUaBvO7UzCqloV+EnZtuV
	cxy4WhlFz2lWlbr3n1e2yWbXQtd6jN0kQy6pJOkiwD3HCTLh+0QsXdsa6b7uXuGTlcrE47G5adw
	/XKeWLb6c2+VhOOGjByl48PjyYyq7Ehf2dL1e3geVpa9Iae9vqlqzlr9nHPLBy3vTGRlU01u5iD
	31mddDn2NwR+XlAFrZdM8d0xRdV6On+Pld+argCfH+kalGggvDw8jAzdLAj0KiDh5EWpsAsyDVO
	GZ7kzn8gkUxC/9r1Ksc01FUAFIDVd8e8sHTwopVWA746wcnBp0onagN+bo6ul3VcAzZV1lugcrZ
	wgTPPiwDeJN5oOA6qyHwKudNfiUOzHuC5g6bEQEueGBrDvK++wYOcv1K59iztd0+0FE9yKGrFip
	f+7fGU0ffgOjq
X-Received: by 2002:a05:600c:4686:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd8248bc8fmr106798525e9.20.1797339667612;
        Tue, 15 Dec 2026 05:01:07 -0800 (PST)
Received: from pathway.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc2144sm46080475e9.8.2026.12.15.05.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:01:07 -0800 (PST)
Date: Tue, 15 Dec 2026 14:01:04 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 08/18] printk: Add synchronisation for concurrent
 console state changes
Message-ID: <ayE6EKwD0RpJlxaM@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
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
In-Reply-To: <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>

On Sun 2026-12-06 20:25:18, Chris Down wrote:
> The syslog actions SYSLOG_ACTION_CONSOLE_OFF and
> SYSLOG_ACTION_CONSOLE_ON currently run without any locking. This creates
> a race condition if two processes attempt to toggle the console state
> simultaneously.
> 
> This race has existed for donkey's years, and it can already lose the
> saved loglevel, as shown below. Upcoming changes will introduce a second
> piece of state (saved_ignore_per_console_loglevel) to be saved and
> restored, which would be lost in the same way.
> 
> SYSLOG_ACTION_CONSOLE_OFF and SYSLOG_ACTION_CONSOLE_ON are only reached
> through the syslog() syscall, so they run in user context. That context
> is allowed to sleep, so acquiring a mutex there is safe. We also already
> make use of syslog_lock in SYSLOG_ACTION_SIZE_UNREAD and
> SYSLOG_ACTION_READ, so this is consistent.
> 
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1900,16 +1900,20 @@ int do_syslog(int type, char __user *buf, int len, int source)
>  		break;
>  	/* Disable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_OFF:
> +		mutex_lock(&syslog_lock);
>  		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
>  			saved_console_loglevel = console_loglevel;
>  		console_loglevel = minimum_console_loglevel;
> +		mutex_unlock(&syslog_lock);
>  		break;
>  	/* Enable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_ON:
> +		mutex_lock(&syslog_lock);
>  		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
>  			console_loglevel = saved_console_loglevel;
>  			saved_console_loglevel = LOGLEVEL_DEFAULT;
>  		}
> +		mutex_unlock(&syslog_lock);
>  		break;
>  	/* Set level of messages printed to console */
>  	case SYSLOG_ACTION_CONSOLE_LEVEL:

Note that the race can be fixed without any locking also by
forcing the minimal loglevel via a global variable, see
the POC at
https://lore.kernel.org/all/axhNCyVB6UzOxJe9@pathway.suse.cz/

IMHO, the right approach is to avoid temporary manipulation of
various loglevel values. Instead, we somehow need to define
ordering between the various global requests to make the consoles
quiet or noisy.

That said, feel free to keep this patch in the patchset. We could
rework it later when resolving conflicts with Xuanqiang's patch.

Best Regards,
Petr
