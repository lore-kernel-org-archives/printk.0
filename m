Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351528;
	b=fBKAJAb3yEn8WXnXz2yRVbGopujT5nKsp8yj9HVxY92+BEzNleQrOn1pnAoi88HJoNYn
	 QVqol6tvIjZ9ENKf7fO1pI8vOXdgslzq80zqVaGxU+29gHBAtHV6bCE+cIwmI43uFONSj
	 jSfNRLMhDkv19Vq0Zewpnsmc7tfG8MnLscPK9I6VEG7Sq2aVL08/VkaNaPqa03+f7DZ8J
	 Df6LaAy7tTbQDZFtlcKryMHJZQJxttbaTS8h1glQVpTEQ8SDl//nr6UmFu9/j3SIFlycr
	 FoIvRAUgIg81514/AaMOqLBRkzJMq6IsudEzHGEBW7chQ9lpZQW/etYXt7zAzCm6zGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZXtLHucoIuP3YnGNfyHdcOetjNLFvbAF63hvUHaQYMc=;
	b=C0saqIAp46vzAbDlhx9sXnjKej0PaECyO9T8RLLvutpSywrAlOL8gI54fenHkhPj0WYr
	 7pYOhHWBeNzEoAndhONjWZDJrziPshtNwBh8oq4rMJ7jC3pkzKSwKmqy/WiKx/u8jTors
	 qg+PZMPlaE7btehcfkcS/OD4awH3KgrkhMwYiGKhv+HYXyEKUas8y/syprVeKgNMFIKNN
	 vbBc3jyskliaHmRmXVFzbRbXuiWe0N+9XITKH5unma5kxt/4J+vCFh/2PBUtGlHAuIITH
	 R7xkTOVmr2h60IPcvvvrNeACvY8b1mRmtlwGPUtohIn0ksbyDVPfsvMhH7X88WubN0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G4uUmQlL;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B38B606A31F
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 16:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B38B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G4uUmQlL
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so6999325e9.0
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 08:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797351527; x=1797956327; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZXtLHucoIuP3YnGNfyHdcOetjNLFvbAF63hvUHaQYMc=;
        b=G4uUmQlLMgMXWTGLjCGlUQbs9GqdCAyUKx9BH0xceN3O5IEkbnS6+xiFYIkD7ShyqQ
         R4HZ4ggUm86f9mFAa6b5ISa0zTHGX0w7Z89ZlSS2WwM+whmnfpnrVfI6acPhLRqbljMx
         +HoGJJPNnw0nZccT+TXcp+j5CKx9wOoJ2P99PgAuRxbo0KQLFP98WhINRUk5xBwLODzW
         N/2t95a7FokWBhHMSNU76lBISosKXslkoX1Wu5BMqg6KcQzQYhrugHo22JwhN07+9FNc
         PA+OnOUK4irAzTkElKXeIkj16BhU0O8Xei6lNPh1G8y/HJLKeQO2G3oY4ZOO81MCt03E
         45lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351527; x=1797956327;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZXtLHucoIuP3YnGNfyHdcOetjNLFvbAF63hvUHaQYMc=;
        b=I4o0ahdt1ZDCiCk9wBQgLRRQhmJHOgoC2S0yNsQ2ZjM+nKAbUgpGXVVbqBpMXtSLLh
         q08y77LNVncYCE+GBbGYSrJ1C3pKb1ysh6txg+aI+vgS6w6oAD3NOx7XM3Aui1hUqaep
         x1e6lw75JmMvQERXVo4HdrOszAGecUeJpQsmdWQyvbSxVMNvgUyCisEOXgkwKmrpnJqI
         xDZuNZwLtyZzWFvHDJc0mDr59qFloea+sJ0XVbKbuwcGIrutglhUQr1r3MkgpvZDC6Nz
         1LUcgUahlAEox/jGG1wX198OItgSgB7Qv8zenC8FrrrmGhoa+eCL2uRWrkb6z2UGpJI0
         ZZeQ==
X-Forwarded-Encrypted: i=1; AL+hErFPf6fuaL2LLQhXpmmGbIyFhJchsJk47QRcpswlOqKLAJfUmeR46iSlVTKf6jMlsofWhhGONO4=@lists.linux.dev
X-Gm-Message-State: AB4q+uF7qlLddsYk0mrfxzwIa/Y25VmW6A309v/Poy2UQVQZPOtXCarI
	ZCxi6IBqYHbjKKZZbe7Wh6RfgWkMJsC8yZpEx8f0al27l7KUc8xry0V6bnRWkirWgN8=
X-Gm-Gg: AZFdTZfn9YOKYEBFNcay+s5qgIZajUaPtsBDa+CMlqUDLsLWEyHPsOclso1xOiimAtZ
	7hNSvXwJozD0YPd6Rlh5B6Agl9RXsAByKmG91u7+JBeTEva0OYghBAd478UOWKvv5i6lTvGwB92
	+QSlL65HJb8ySmIxtiQi2qzyZri4isuU8e9TJ/AtJ/Fo5DfZMXmmA+8eYWImbDyaPStimhOEHgU
	BQ0mrCh5gr+5SpmzLoK8SaaCqKW3++8bApMoOK33nLvk2C0GJKD7jApsU+KY0Ys7OFOxd80KgSC
	Bi5VywXj+JwcpgBHWlSR4n+gABUJEv4wX+oF1EnzBEOQftxwLfbH3v2F1L2GhyyElelPiE9XmQZ
	ZrSWPK7vk8jcgF6iDbHO0Y+vTq49sULhpKnjm2V6MpMlqFKnyEajKjminTXpA74ZxEtekuTY/fO
	//TnEW/T+Ou34QNh+wjlJIkSY26dps7wLFaSq/LVahsMNGMgQpMf0XYmWmpYZliHrxuW3rk0ULa
	3o4tUwS/PVLNYF+dh2ei1p9SiCiBoWALV5dxYR0gVl41PFVYlCtEtnn7GXHEICYUDTMX2IaaKbh
	n3VnPF4GuHkcg1+Fw/3zO212OJOvmS/0j5PUSFN9D52hxgNv/bDJQz/3Oau4TwNNMZbks5nvhH/
	5R891rPJoWe0D
X-Received: by 2002:a05:600c:620b:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd8c55bd6amr46417185e9.3.1797351526733;
        Tue, 15 Dec 2026 08:18:46 -0800 (PST)
Received: from pathway.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6ccesm4669780f8f.38.2026.12.15.08.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:18:46 -0800 (PST)
Date: Tue, 15 Dec 2026 17:18:44 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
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
Subject: Re: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
Message-ID: <ayFoZJioar4n1xwr@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253279@kernel.org>
 <axtvtjQxUHF5bwpK@chrisdown.name>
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
In-Reply-To: <axtvtjQxUHF5bwpK@chrisdown.name>

On Thu 2026-12-10 22:36:22, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Can saved_ignore_per_console_loglevel hold a stale true value when
> >saved_ignore_per_console_loglevel_forced is set?
> 
> Yes, I can reproduce that. Will fix that.
> 
> >Should ignore_per_console_loglevel be restored before raising
> >console_loglevel?
> 
> Yes, that order is better.
> 
> >Can this pr_warn_once() fire on rejected calls and miss valid ones after
> >SYSLOG_ACTION_CONSOLE_OFF?
> 
> Yes, the check belongs after the level is validated and the override is
> restored.
> 
> >Can ignore_per_console_loglevel get stuck enabled when console_loglevel
> >is -1 (LOGLEVEL_DEFAULT) before SYSLOG_ACTION_CONSOLE_OFF?
> 
> Also yes, although one has to write -1 to kernel.printk first, and
> CONSOLE_ON doesn't put that console_loglevel back either, with or without
> this series.
> 
> For now I'll keep the saved state with the above fixed.
> 
> [0]: https://lore.kernel.org/r/axhNCyVB6UzOxJe9@pathway.suse.cz

[0] points to the discussion where I proposed to introduce
the global variable "force_minimum_loglevel" instead of
messing with "console_loglevel" value.

It should remove the need of adding saved_ignore_per_console_loglevel_forced.

So, it should simplify the entire logic here and hopefully remove
most or even all the above mentioned problems.

Best Regards,
Petr
