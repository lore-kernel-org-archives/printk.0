Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003102;
	b=xz999M5kCA5Khwap73kYtJKe/p/RrYfxrtATT1k5e4NvPf7Mvq2L4sNOYYgzUFhKcm7J
	 vLN6V3quJDvieQSkENazEyYrI8l2G/jpMBSYo/E+F/sYivmI048itV7K/GVzvgoAYvJki
	 RX8TI0mxuhJCsz7VuhtnWVQsC8hzmUlZx6ZcJzF2I55iDotr02hMTd96pgeSTZA++mfur
	 YaqC1xcwCyVsWF5ywIlExy5jf3vNuKngfkCQlMVlZbeyJXaVE3IBDftDidPIwPPOS+Zr2
	 L3h6+yC4azYX/7xu1AH8NKRV6Ta3YJjze+G90GYmmM/wjmbV/d1krh+ZxLzXuISU4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tGD/5TLDtkH5Q1FA3FfvvLd5phd5LZlwDpyyKUckTDs=;
	b=Cf8KVL9QwFy5fwxSuSAilUvmednHlcZXxpH6llm2q3qYevW5ZqaL/522skO0c3vEkIJ+
	 6+7YLrf3Tj79Zu2rBP4lx/bPNnHB5xlJynDWOIRO0Y0oXT/oD5GWCOox3bZiSA3LqKO79
	 /5Vw51o2+zLcoXJ6KSkVUtX5wqAo3Ft0GKVGI04DCUEbqG1eVoadgVuanLlI+QxrJalrC
	 RfoO+CEQnmoHpC9dVwGJAnYTQrC0AQxmJWxCvms9yl/Lm+6NJnoKicxA0+eQIyamGV4S0
	 qYDZRWeb3bgekLJ+IEiJZrXR8NAS+XEAdvYiW42nZuJPE0X7dlPWky6xAVxksrPZzYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Z2On73EZ;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C609606A336
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 15:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C609606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Z2On73EZ
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so169592666b.2
        for <printk@lists.linux.dev>; Fri, 11 Dec 2026 07:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797003101; x=1797607901; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tGD/5TLDtkH5Q1FA3FfvvLd5phd5LZlwDpyyKUckTDs=;
        b=Z2On73EZ7YNv3Xdl5n32zjLbHS86A0rHxT+F6ZZybkCsr7WVp3GAococgohGfejIyf
         go2dhDXk8kAa8oOZZ0j3I3rU/OeMDP0ZGMn6QST24+WUlZDDW10NcJDqbi2thdgXGA2q
         +PVHv3zLeqzghM5K8brRA2A7HkO/MW1tjdjBgGpOz2jUR1rT9jrVISP3m0Cg+eEIq2/I
         +qCXKeQQM4TLszfMBKXICgNC1PKEVMgcoIyoexzKgLqSJy7j3gmL8BoeHmE9wjg0N6kr
         okyxuytHKx2vfkIcr7FGvLoWL0wpJlbiuHmiXhq7cSK6xJWZzWehOHpNkYxqTFBo993P
         l0iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003101; x=1797607901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGD/5TLDtkH5Q1FA3FfvvLd5phd5LZlwDpyyKUckTDs=;
        b=c0wmr6u/RNWPyyymkc8J1kwVTtcQtfdl3uv96PgB4RQPxRgr2cdRxqolqxl9Fab8bW
         G1Df/1APZAaLxH1/Gyi08f4nBg3Hv2531fAiu5QSgEwmWQxu5iDcm46XW6xweR5pYttl
         iQfTtDeDkWPWld/B1ot8KNXy9KGp4nYQ1bJQ7dT0ThB41D+Q4dEjcly33qkCqGBhPv8D
         xau6DywDYEvBI/Z9pKH3nDA238IBUM04xHIugIJNS+Dm7clVYRo7bpwIZVd2mONwJFDJ
         Q39rbbGZBm+LTokGxxaKVGXWG/UTu+WU0fmpMpz5OMyK4ngBUM1pqBwtCxXA8KyMo8kC
         JEiQ==
X-Forwarded-Encrypted: i=1; AL+hErGjMhLAS0BSp99stCLD+vZXKtwOuqnd0Vny/R4gPnlMN/q9wCXoQO7SWJ2J6kfEFWF64kFWjsM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+5H6SlueY70EW754fCZjIfEYNMGvDmRxUUctRgFxn/y0ETp7dM
	3FePiogREYPDchv4PSqw3e7XL908JbC0TDjJZ+mE7iULdjrFpSh249lGNoO6m0wnw78=
X-Gm-Gg: AZFdTZd3w5X/iiuUbm9tv2WYp03e460vwcqjeZkKpEJeQyzFpMkJ1Q9v0i7dag/aNMj
	/zuzXXLBEfoxUGOFcJbY6Iq5clJwxg+4XasSvvPISNz+V5BXZEychZL5aPcGmPuzkkSco9cOSnz
	GWZ51jHlqoBIB+b9vRHy3JzNmXcvF1CVcMIasKO3DEmu8yLqpxDKZ+8pbZtVLVrx3HKPsWvY3hk
	+G/KS1/BmCiI9KTFYglazMxWboa8833UP/loBnfcHIYK6UXrfEkYA1C7PisFqjHlSBCE7zR1/N1
	B1vX/GY2VX3QOfw+1CQatiGpb04o2DiT7EKtOAtx3hUoUSS62rZgMT8xzyKo03tX8yIWPxqRH4u
	q3LyG29FoIJnb5tE2FxCB85F05tt8LCqwKAWvp0uVve9UISJHAox6dqkIHQGubURio+kdd31aOZ
	vDgI1flBvP3ZeP2zvgLbx7Ef0la5w/cEqe+vbdRVu+YMqd6c9Uigyeflrt0abQA1cW7a3RsSkzI
	L1/aVDtGzDURSk34EDA++kz57oomx/5uZrdyPezWPbw9aod+P0ZWIxBrz8hRPNbVCITwaXECe12
	ShudhLSbp071tmkAqSay
X-Received: by 2002:a17:907:2d2c:b0:c55:913c:f80b with SMTP id a640c23a62f3a-c55d1105179mr231275866b.22.1797003100786;
        Fri, 11 Dec 2026 07:31:40 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6623634f8f.12.2026.12.11.07.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:31:40 -0800 (PST)
Date: Fri, 11 Dec 2026 16:31:37 +0100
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
Subject: Re: [PATCH v9 03/18] printk: Prioritise user-specified configuration
 over platform defaults
Message-ID: <axwXWV7-9o0Jxhge@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253285@kernel.org>
 <axtvqwtVUCr2bBxf@chrisdown.name>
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
In-Reply-To: <axtvqwtVUCr2bBxf@chrisdown.name>

On Thu 2026-12-10 22:36:11, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Can this overwrite c->options when a braille console entry matches an
> >already-added console?
> 
> It can, but I don't think skipping the update is the right fix. In
> console=brl,ttyS0,57600o8 the options are the serial settings for the port
> the braille device is on. When ttyS0 was already added, we drop the brl
> part of that entry, because brl_options is only stored for a new entry. So
> one gets a normal console on the braille port with or without this patch,
> and the patch only changes its baud rate.
> 
> Petr's preferred console cleanup makes such an entry update brl_options
> [0], and with that the braille console needs the options from the same
> entry to come up with the right settings. So I'd rather leave this as it
> is and get it right when rebasing onto the cleanup.

I am a bit confused. What do you mean with "leave this as it is"? ;-)
Do you want to remove this patch?
Or do you want to keep this patch as is?

I do not have strong opinion. The inconsistent handling of Braille
consoles does not look critical. IMHO, there are only few users
and they configure the serial port just for the Braille console.

Anyway, there is a risk that this change might break some particular setup
when the options on the command line are wrong. But the new behavior
makes sense. And we should try this change in linux-next and some -rc phase, ...

> [0]: https://lore.kernel.org/r/20261111154816.71103-15-pmladek@suse.com

Best Regards,
Petr
