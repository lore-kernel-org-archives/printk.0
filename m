Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953587;
	b=rN3YonqOXxKr988wflW0Uc6x5Pxo7ZSHvXx7pPFWeSmuiP4KcUMv8d4/EMYGQvWguKou
	 6fz2TAYwtAI/xVh66I9uJPgmnzEx8p2qYrIErt5w1f4xAo71dvzhwbb4Q5DE64gKp1aCd
	 BTvepJphZoOZNyk/3Sbz6jrzUlWKG2IqDoP3VjB3vNiZ4qYer/5dZxe2mRQCDy2v3iBOe
	 04pQcNHNte/M9YR73nYrgduDeslWRSqcyueW6nABACxMyxfeYXE56D5YpXj/owJGU/FTd
	 M4BsaXH+PIjhW7hUbgq3WOJPRNIT06su6AEWaK5eZB9tj7YJKDZOxKQwNCc6ZiY78nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=H4QvB0OET5AFQ8DK4SoMYB99aG5QcmQ0Tmm7F9aLGS8=;
	b=XMF0Z9edhElaxSkVlg//604jKfsRDJRtFm3s5Av6esw9BovFrHhf+Bk8Tz8Y/gO9Ajdq
	 6IjPvDabN11eL1eCvwWmuxmhMcamSOv42G9BPu3cI76Zw+1n9dK97Vl82f1qBqRzpj7SP
	 1Pn4LHTatPngBm/49e0SAZcDAQbDrLwgkBnWfrfQYIEJP1bTfVeu+4XAwb9YtjE0p69dq
	 N9rdSRGYfdMobX53k+gggNhndI4ZjdKajcSuiZB0yZ9yui5AmCfO6WFTLgdA/39c/fWaG
	 Hp81gc5peiIGOrj3ut1BrYZyGadTvKULTjBUNKeNzAPElrffCnjO3bLq41tC6HL1VTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UdyN3Jxj;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7736B606A31A
	for <printk@lists.linux.dev>; Tue, 22 Dec 2026 15:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7736B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UdyN3Jxj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so5861925e9.3
        for <printk@lists.linux.dev>; Tue, 22 Dec 2026 07:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797953585; x=1798558385; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H4QvB0OET5AFQ8DK4SoMYB99aG5QcmQ0Tmm7F9aLGS8=;
        b=UdyN3Jxj2vvOJD+PJy5nU+fVNpw/5dcoEbvRnBJirltqfg2gDAfqIy6ork1dTLXGgt
         lkyENLmmifxeKflQYsMKT56oA4Y+X0XvkotIMQGceBcLDMYff/P33gPtLylUKZPXdFW+
         50fGaCI0y/UCL7RhU8eJrz2UuiWeR9ml7C+CdPTMUQ8CpXwM6cnlEB5iPw1IeUkMl6zB
         pXMpKWgNc8SDCU9+x9y2hHpRkfDHT+6MLE2ZDdhJQC4EAbkI/cSTg/Je40PePfE6uDlp
         Y5xYYkakj0/vaG7jvFTq9ZycxPr9yn+ydlWdxVrH6namZ36wb58f+3vTXDlVFBxwT6f7
         tTmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953585; x=1798558385;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H4QvB0OET5AFQ8DK4SoMYB99aG5QcmQ0Tmm7F9aLGS8=;
        b=Y1Q60GqI2n8Pm7qAPzDox32YStqFxWhiIJRxIgYlfTiIZ7Ig/M8973NP+wypF74h5p
         8bnYpGwsMS5ceuJjNL0SoKBIcPvro5kaN5r02IxxtwjZNPLEstAhZD1gQTrq1MkmJtc6
         VhHwkJm9EhfvWvK0hqxqqTiE1vXbdYoKugXhfCZ5ZwblEFqSxTBpbsaY/s3fN65cO9dz
         pdOlULcphRpex5OIrBARIxG5tXizMAwtwBOSmYPdK3COZvNijvMyvRuPhMkvkgHqVJNJ
         ut5qLXlxmylRuAxfw+aQ42EBocseEhv61AEbn7N18K1K7La+U2gG0s1SqOtEiA4ldDyF
         itVw==
X-Forwarded-Encrypted: i=1; AL+hErF/D+jA0DmRan1jW27i2IERY/7gzhlSfSXwVxytw9aeZy1hBg0/mzQMQIJUHUDAeWJNv2jGUa0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFBQXn4BkS1C43+FPEnkZpBR/aGwPJ1BJAizfkF4zA5jwuLW1Ss
	hL1/wB160Xkrr8yevVDkuq9lUwjr5el4Y0BuVkxZQGclwIqEpO7THlIkve0z+6bLkrQ=
X-Gm-Gg: AZFdTZfnI4NF2qYlBa9pjYnpEe8QYDGw1DF99QQjFw6t7/WwDYljQhzbH9Q77Kqf+77
	1yPKNy1Ib3q/VHZla0rt152Gw6sBDXXvEBPozZvwmJX+2tGgg957bnWmCzO/oFw6g8R9X52STsf
	+f+jj7rn6+CusbNWzW5UNsB8e4bKwtbuVBNdWnVsq/HmwHCDmY7CcTMyDIjadqibw11GoqMLGNQ
	SwAgBM/mRW+6o9NaKtD7B5DFGuoOswXRXNHH6Kect6LbNxWVQdeumEs313GR/64qX6cq/NFmbT5
	K4z4GX97Fwci+vyfVtrAofcMpmusXswUH1rfuRGJuvsC30i5MyLH3e2+IlKvZ2W04Bdo2qPo/rC
	WQG2HWzQ3QUL9DTJEv+ySDE0hbwg5bcRHSSDMb5i2OM44NEAJzqsPPo2AgeS1xEiiu9Ere9kv7f
	B9zy3S4OhFXb/QAofxkzNmT6TkwPR+D6UCSmF/Xagudz3PIRqM4Zb3K8ChBtxaEUKPyFkHP+39Q
	sa70A6yo8ieFbbCrmjzbakx+w4fw31kxZECZUjviZ9H09Sx7m3ZmCu1JfaEVKTEhzOPMFMVjbZW
	MTXPTDwFmjiDHO00QFZOgSc7VPP/TfBLM308d2xhVCqmNj7O/7Hs
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr48810225e9.13.1797953584771;
        Tue, 22 Dec 2026 07:33:04 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm306533625e9.7.2026.12.22.07.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:33:04 -0800 (PST)
Date: Tue, 22 Dec 2026 16:33:01 +0100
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
Subject: Re: [PATCH v9 01/18] printk: console: Add a sysfs class device for
 each console
Message-ID: <ayqYLVIeGEyiy3lt@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org>
 <axrdlRWteFEe_aDw@pathway>
 <axtvqROYYdIx1fvQ@chrisdown.name>
 <axv_ccy3S-cfTG8K@pathway>
 <aylCqyo5cLfE7rKl@chrisdown.name>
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
In-Reply-To: <aylCqyo5cLfE7rKl@chrisdown.name>

On Mon 2026-12-21 15:15:55, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >A better solution might be to unregister the boot console when
> >a real console with the same "name" gets registered.
> >
> >It should be rather easy. And it looks like the right think
> >to do.
> 
> That sounds good to me, thanks!
> 
> One thought is with the call below the loop the boot console is already
> gone by then in the usual case, so this would be for keep_bootcon and for a
> real console which isn't the preferred one. Should it happen with
> keep_bootcon as well?

Good question. I would personally remove the conflicting bootcon even
with keep_bootcon.

IMHO, it does not make much sense to use keep the bootcon when the real
console driver gets registered as well. It would create a duplicate
output.

And we already have a "precedent". We ignore "keep_bootcon" when
a boot console uses a code from an init section, see printk_late_init().

> There a new preferred console starts at the next
> record without flushing the boot consoles first, so we'd also have to make
> sure that it picks up where the boot console got to.

I see. It would be nice to handle this case in get_init_console_seq().
We know that the conflicting bootcon will be removed even when
"keep_bootcon" is set...

> (This also changes which consoles stay registered, so I'd rather send it as
> its own patch than fold it into patch 1, if that's ok with you. The warning
> can cover what is left in the meantime.)

I agree that it would be better to handle this in a separate patch.
The temporary warning should be acceptable.

Best Regards,
Petr
