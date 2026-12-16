Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428268;
	b=1nGZ2gOhouNrabFtyysxzL1fORBcxwx95GTcdhnV4fA22tUszIiTKtYIR7KMkLG/yskp
	 TiOqfxeaCsaSb8Z7XLlXSgO9YcJ6YfjDvEuYqXAScMlskndgREcYXbWpipwMCYqYtmXn6
	 ZORU78OCsbHl+Q1ka5IOtMYu/r2VJugv8KwoPvXDlGk5qpzWs2z00JN/a33FWs+iS0BKT
	 hYStYKX0DM0Rgh/T/W6fyCDUqcUd/cz1/ws8LG/dZrj09avZgutFuLMXNSZ8vppckRy8U
	 TVMoJ4EdwOoQFnyag6oTLwQR0e3P21d0kRIdqr+vKDEJQWppMtmDqftMy7GaPyHmGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iHzbWMot93NOndO6ZHss4fDzwqYotGRdEimtMGS7E50=;
	b=zzAQ0fe50wMiPAxtPg5dT15gX57KMZiD98OVFd2Eih+6HcXHmoJhhC3Weu7vgQyV5iUN
	 YYHxIHjFhzb1sbms6tMK1dqRvbRG1cLdfeVoKVAPuqEmf6IHeo+79766J4kglt35Vcs9A
	 mzbu0KsgiPKOgdI+IxdMpAEb+En2QDpuFdvBQXgD7ojxFlZ2657lWqpcpmX/dpUkzH1vI
	 oBz2kY1dcnv7rh/GYGP3xcLLMmJYPqNt3hC31Gy+/nhq9V0f1zPYkY0V10MUGieV+yjng
	 ggsl4inAptxA/lRmGl2P9OQjdBZz+XKbeOf3BmWPiqIOwkIhDkoaERT9ovwGlAnBg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ut3QgX+I;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33C3606A320
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 13:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33C3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ut3QgX+I
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so17517995e9.0
        for <printk@lists.linux.dev>; Wed, 16 Dec 2026 05:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797428266; x=1798033066; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iHzbWMot93NOndO6ZHss4fDzwqYotGRdEimtMGS7E50=;
        b=Ut3QgX+I50+YzdiNjs4OOY5qJjTOa/RVsrK/uo8/+d/5ZLZ77G1Y4pvm+rS/b9h91P
         dHuUOzRBrarrZ/+ixHpdSVEenQNQt1Gl+I8EJH3u01ssIJywqMUcKbMaNG5m28+gD1Pu
         stgHoi+HPSl7d4soBTwB9Azhfl7vgKXgnp+044dryqbU5GmtsgXGFW6o04hnM4wVzLsR
         gzsKnwpkBdniMC5XPf1wd8yLF8+ZMXGAF9K7L4N2fK2jMvEjKqDXMd2WWCNPf5C0ISsT
         vMi6CxIh0Nfupk1KIizMmhDFBQOsYIoQsb0VcDFPQI7pa/ddWnmkpc/kBwKcCv98HJYP
         jWcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428266; x=1798033066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHzbWMot93NOndO6ZHss4fDzwqYotGRdEimtMGS7E50=;
        b=mIs0GylIxBqZpSmsBaLqrMlMacVDgq9+HJ6QwqnTXTJH6IeBiGNis48bc0yulj3fvn
         n45JInHNOfS6jrZmijlujiKoVtORCCUNZhMzPXdAfl6YiMX+9R3rhyV5u04ZC++b0gAf
         zgX8t5QrvwnrirBLqgRKXj3m7UcGSQOoFYWyEWEKmwupE6KjyBCX+lIjnl8N+09O6sSS
         eUpG4BJbaVardgPTUnBGzr+j88g1ZyJ7bV3qrQwEb9KW/54q3XL0ajBPK+gstrWCAAN5
         veaevtrljp15lC01OIU1SwZywCpCratCpGAlk1fGw176DoE4nRVDaE6zzlMheLjItS+9
         mGjg==
X-Forwarded-Encrypted: i=1; AL+hErHhVys4fWjCZopROpqF8XuYGoWfOTxSZJ9Z+fZNes4qJwnXyOpqFzYP1O/HpOEaP0Rt3zoEvoc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsLW4onsU/DyJjNi3kflhpNYS+mmkTwx5UonI60cwv2OtGCv1M
	Gp9hPX9/5K6akfKJQhcaJv/DFkP9292bM47NTOc9MDdnEabiediWgJyd9CWFEd5t9zo=
X-Gm-Gg: AZFdTZe/oXrlxtOEAV8uKFpjhyInf0pFCLiYPvHTIvZnUAmgczrPiFY5otZv1J3xk8Z
	0VjRVcUkcjPjG04U1YoY32cHzKNMvT10l9pAGV+4W0xj/qWeC+OhSOS4TKAU7ryt2gIoZqKRXcX
	EeMYYPAzaPCjPJHmqudePck+I649jd6WsDDP4WD0kNZk6tBNBtRMBN3xTzONMKsopzBHinwZHBD
	K25hw/kUo03UMFan+HTi4iSIje4e+CE31QkoKey2QieQelleJrsSCeoKX9yL0MzzPzob9GU+Zlv
	tTWIfQJD6tHqzGV5HXIEfHR3nn47CifNaFDfcxlh34yUAi3Tys+KKWssZb8gEMuj0/n9zoyjjoG
	/tF4Uw9Y8KcS4i0+wBXzjQUM2jt1nZSGKpKD5/ixrQfCpMv7lQoJ4SvJ2LbIi1fLhpqADvBrlRn
	4Ut2GD3XpuscfNzr5PXAsqNOj4Ya3VXb9WCWrJ8m1Yaf8tpG56NiPPn0NF5dVCWZLztPQ12/pfr
	4xHQfBFzGwrFt45H6i1ivUaMVtBWg635rJioqPSnHmV5ARhlHDAT2jTMU0zUjyXm/cuEIxv01Qz
	Yqs/10hhuBDYSnVCcX6t6TS6Zq4cO3+liSW0eOGGj3N1MRMduRJM
X-Received: by 2002:a05:600c:3b18:b0:4bd:980f:53c0 with SMTP id 5b1f17b1804b1-4bd980f55cemr9933775e9.26.1797428266202;
        Wed, 16 Dec 2026 05:37:46 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm6122156f8f.59.2026.12.16.05.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:37:45 -0800 (PST)
Date: Wed, 16 Dec 2026 14:37:43 +0100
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
Subject: Re: [PATCH v9 00/18] printk: console: Per-console loglevels
Message-ID: <ayKUJxABGgdCBE_8@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>

On Sun 2026-12-06 20:24:56, Chris Down wrote:
> Consoles can have vastly different latencies and throughputs. For
> example, writing a message to the serial console can take on the order
> of tens of milliseconds to get the UART to successfully write a message.
> While this might be fine for a single, one-off message, this can cause
> significant application-level stalls in situations where the kernel
> writes large amounts of information to the console.
> 
> This means that while you might want to send at least INFO level
> messages to (for example) netconsole, which is relatively fast, you may
> only want to send at least WARN level messages to the serial console.
> This permits debugging using the serial console in cases that netconsole
> doesn't receive messages during particularly bad system issues, while
> still keeping the noise low enough to avoid inducing latency in
> userspace applications.
> 
> This series makes that possible by giving each console its own
> loglevel, which can be set at boot with console=ttyS0,loglevel:3 or at
> runtime in /sys/class/console/ttyS0/loglevel. Consoles without one keep
> using the global loglevel, which now has its own sysctl in
> kernel.console_loglevel, and kernel.printk is deprecated in favour of
> it.

> This is based on printk/for-next, without the preferred console cleanup
> [0]. Patches 3, 5 and 14 conflict with it in __add_preferred_console()
> and try_enable_preferred_console(), and I'll rebase them once the cleanup
> is queued.
> 
> There are currently two other pending changes touching the same code.
> Xuanqiang's fix for kernel.printk writes made while console logging is
> off [1] changes the same do_syslog() cases as patches 8, 11 and 15 with
> a lock of its own, and I'll rebase onto it if it goes in first.

It might make sense to implement this change first. I proposed
introducing "force_minimum_loglevel" variable instead of messing
with the global loglevel. I believe that it might help to solve
some Sashiko complains about the related code in this patch
series.

> John's sync mode series [2] has its own find_and_remove_console_option(),
> which also takes options without a value, so patch 14 can switch to it.

Yup.

> Petr, John, there's one thing I'd like your view on. An oops or panic
> only raises the global loglevel through console_verbose(), so a console
> with a quiet loglevel of its own, such as 4, still filters most of an
> oops, which is printed at the default message loglevel. This series only
> documents that. Would you rather these paths also override per-console
> loglevels, as sysrq output does? I'd prefer to do that as a follow-up.

Great catch! I think that we want to do it everywhere
console_verbose() is used. So we could do:

--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -3148,7 +3152,7 @@ static bool printk_console_no_auto_verbose;
 void console_verbose(void)
 {
 	if (console_loglevel && !printk_console_no_auto_verbose)
-		console_loglevel = CONSOLE_LOGLEVEL_MOTORMOUTH;
+		printk_force_console_enter();
 }
 EXPORT_SYMBOL_GPL(console_verbose);


Otherwise, I have finished the review. I feel a relief that Sashiko did
not find any significant problem with using the sysfs-related API.

Let's see what Sashiko says about the next version. I guess that
it might be hard to make it fully happy because we read several
variables without locking. But I think that we could ignore
less critical races. The handling was always racy. And the loglevels
are manipulated only rarely in practice. So some races are rather
theoretical.

Best Regards,
Petr
