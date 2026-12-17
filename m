Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518481;
	b=q7Y134jq5MjOPKV7mFtSUVI3fDXeBR3/W0DnbfqEcEYf0+l+G7Mtpg0PMlGe0ZaFLqPp
	 bMRAgpekhLrOXrU/E4sRgSHfD2zlxH/1mQYC9kR8Yo8/0JTzNG/huXYNmDgWynBhjYfq3
	 aQjXi7Co47MVV/A46AM+biwym5Ve8O7a+TAmgIhIpqPbtJmRxnb6/ybEIF7SC/4cUl4Zo
	 TjkjHt0mtO011R06o3dVAxuPAxOb/3p0KeuISzLK4PiTT3eMEbnymmwTET0CpXdg/53LW
	 k5SVQ0KO994a+JuAIUxHOAXZYS2T+SlDxwJv9DW0n6cDj9Ax398GgiIncNhXmSuKQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZSdVktnc6v44ggCwYcKM9F6QGRo2ulVCoHHzuG2vRiY=;
	b=Z4V/dhVhzNKgbtGbI7GuGrzzs6kIrxmtT2ODV0rVAKCdF07QS0B5JG6uXs8iR4No6EEl
	 Ij1tWAyS+whYHjuVVOfLDhkcc3qkAgQeYz9dek5w9TJX+zKV6UoB6h0WJsCF/qKt1jmyr
	 jBSaGEYRfP7yY7rnj6elVEJUbxSho2q64Ag0/Omga10G8+PvENgSjmeKHgwGoF/7WiShM
	 aUDWlPE8SW2zmPzsM8CTCH8Zx/drAhwP5iLGOxNfz6wATaj3Hd99aeIfWlVl6eQaICRer
	 KWABhA1xQultrYfnYu3HrTlH4F6xKXcIlYwa7Peqq2dfe2sNR5RDHQZJ0HBI+lGAwPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Haqlo61F;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DE5606A323
	for <printk@lists.linux.dev>; Thu, 17 Dec 2026 14:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93DE5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Haqlo61F
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so7690435e9.2
        for <printk@lists.linux.dev>; Thu, 17 Dec 2026 06:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797518479; x=1798123279; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSdVktnc6v44ggCwYcKM9F6QGRo2ulVCoHHzuG2vRiY=;
        b=Haqlo61FhNBKhhtdvlmI50YYhS2JFnUdJValXQ6fNj6uf0XFfZYDk+JczZL/87VxLS
         JzGzqwjvTSJphO47JxezaJuMxdBAwJ8tJ7WYmTYCN5cgkh0rk2XJTnXZ9ZvgXlxhS8AP
         FqwpgGOcurZt4dGUCbaMA3b53PsA6A49GrMEXpc9a92zq1QklNEMIS9FSwz/MFYlZ9i3
         5VFM/F1Nwb2YL5VA48r++2gFUv4vgSj/mkLKWOnCrCieW/qFIL9WAU343FRXPJl21uj3
         2PMcD+aAHT6u+MSKex9Ou2DJNVebbuHGcfy35T5UOugmW+eL7SE3yoatp5izNli04x8o
         JxMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518479; x=1798123279;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSdVktnc6v44ggCwYcKM9F6QGRo2ulVCoHHzuG2vRiY=;
        b=x9nwPP1IjpRHzB9YfInJ0FGhu8WQCyHedfXf8Oa6ypUMVF/fWnGwqvwxeLjXlFphxu
         QlTudTMDKqxm31dEuKj+ZXnka+XeV6JdVXiuwkNWtUCFaY1JIiEvXOt086G1ssBwXS3m
         sN/3bP14rfrTjVGvN4XseCGh7rpXZv5gQCJMSe7TbwgKH1sK5LsIqV9Fb/38SVwvi82G
         J1eWWJruRiYEbC/cNgQN3AZgR4Mk0H3F02q8+XFtinrmB13ipWrOT2lRp5gbL1ChMXut
         vWnBexOSvTi8ljy+BST4IWGI/xPDf+FJDOLfCukzk84Et4VdIWItvaqXWnOH7Uj55oJa
         +cNw==
X-Forwarded-Encrypted: i=1; AL+hErHqMI7SoDUUSecln0tCNQAxw9wvWiyU7z6iVcCkDiN8aTFhjrVvhs25W6wIXgFgze5UA5u7ZSE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEd6F76exQ7Zps0FpRuoE6BLu2sp4xlM0G2FvkJSmPXF87FzgPp
	Nig4nrjpxwY8tTBTMuseTd7Ed+XCe9p2PYFQAGdYWDOogKBr7f/8qleHWITvCAT8G7w=
X-Gm-Gg: AZFdTZdXG9uGCzn0TAggWVdp5T7t2JEPHnIAvAFB1OTDJIZ2N/D9obsK4p1S6rhBfe2
	GTcuTwOyf072Ky5RNYYU00wnJTZatBqnZ7tSg0zfQs6R+nw8lB6E7jVIejt6dWe8eaQtcvzJXp3
	dw41l5MPKrq8XrCsAX1NXsxGtR4pNo/lJVfw5sF+6yDiqs1d6GGxUYooC6sKG5M6YFYne2Ol60n
	nEHPLG2aBNtFWPkk4spXyjfmUA4qbdkGA69BugTJ2zlAPrlFvQ3Qhl91/kbGDxRsVxrNePQGO/O
	P1sX6DRtCdXIrA6puI9/thVcGa6TDZ8EQIYwy87zDXV5UG+vsZ2Pcbtp4IyGUv9B4ex/rc9NSch
	YTDtoiHRVQYpR+CGmM6/Nhuevc3KI2FvdsK7Bg1qngtwJ5Z4YpZqQLOghFVQ/hPjfaUHm8zCW61
	lz4dr+ulP2fWf5RYwNdD0AYQPQyf2uIQcIANnXvak71EUH1LY2YuiGJHWNkpgnf/ysW2Vmw3iNH
	koVDytpPpmuZuMEBLOU6BFzbn+MbLDXUZp5XCtEqI8YWJjdv1s2QQj3nVJULGWNkdsuKLQ49/uo
	MIKAajc/G/rc98z8ASkwnDffH//tqLRrv9qWSng=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr33706265e9.18.1797518478656;
        Thu, 17 Dec 2026 06:41:18 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm248843245e9.8.2026.12.17.06.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:41:17 -0800 (PST)
Date: Thu, 17 Dec 2026 15:41:15 +0100
From: Petr Mladek <pmladek@suse.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Chris Down <chris@chrisdown.name>, sashiko-reviews@lists.linux.dev,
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
Message-ID: <ayP0iyF0WFnGkmYj@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
 <axtvvtUrDj1iA3eX@chrisdown.name>
 <ayKNH7ysjjCKWmzb@pathway.suse.cz>
 <20261216163448.523dacd7@pumpkin>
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
In-Reply-To: <20261216163448.523dacd7@pumpkin>

On Wed 2026-12-16 16:34:48, David Laight wrote:
> On Wed, 16 Dec 2026 14:07:43 +0100
> Petr Mladek <pmladek@suse.com> wrote:
> 
> > On Thu 2026-12-10 22:36:30, Chris Down wrote:
> > > sashiko-bot@kernel.org writes:  
> > > >Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
> > > >fires on writes?  
> > > 
> > > v8 only warned on writes. v9 warns on reads as well because Joel asked for
> > > that [0] given that the sysctl is meant to go away entirely. It does mean
> > > that the first sysctl -a after boot prints the warning, though, and
> > > 90f3c123247e ("panic: only warn about deprecated panic_print on write
> > > access") went the other way for panic_print a few weeks after that
> > > discussion, for the reason given in the report.
> > > 
> > > Joel, Petr, would you rather keep the warning on reads, or do the same as
> > > panic_print? I think following panic_print is the safer choice, but it was
> > > your request, so I'd like to hear what you think first.  
> > 
> > I prefer to keep it even for reads. It will help people to learn about
> > the new interface.
> > 
> > We could always change it later when people complains.
> 
> You need to give people a chance to update any startup scripts.
> Especially if they need to be able to run old and new kernels
> with the same userspace.
> 
> Even a message might be a problem since the level might be being set
> very low very early in order to avoid too much data being sent to a
> serial console.
> 
> From a point of 'not breaking userspace' can you even remove it?

Honestly, I am not sure. But the /etc/sys/kernel/printk interface
is really horrible. I believe that only few people know what the 4
numbers mean and how to set them.

Also it won't be sufficient when people start using per-console
loglevel, ...

Best Regards,
Petr
