Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426468;
	b=3YPHWKqEi9QVb8DSu8FMTdOCv2MMRBUyvckGJPMl2H+jQYJGVLQcXa1LcctyDjxMmDJZ
	 aI+wLR4iCEGzx8vI488IUNJNR5T6IwePzIDk3nHZ3dEqrhT9b/eMeTariuif494a0of5N
	 syi3ETkqj1nFlJszUa9MgEPzb9ncIE61EmCDyNkcYBhrsx45q/G24t2mmiDx94F7uAH+3
	 qjwwLhwb2lVdTJgCLpmpQdgSo0PzCCNK9eUFVS8zyUr+JlXuQTT5xUgTUpxkmYapptyqU
	 2kwqHylD8fnKGW6qwKVVeqI0wcYHpRQwgOs4rxjx43KooTonJtYui7Wv4kXgm5tN/5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Kfp2JB8BOAjmTsrmtupNtTUC+dINRGta5BO+GYNm/i4=;
	b=ey103OnUIhIeRvUyczy/c/Df9HpfqzXyX3rOfHmagEoqCZyI4Sah4YJUqPcg4ENselEQ
	 xBNfBTmC7ogXSmBK/kQBzIgYEDCJbh8jV4Lo6tr3iN6TOk+myRsjKCYBhGArjeIk+gSUg
	 KUPr7Htyik2VcKswszPEQfqXk2DNASHF1CkYHBVjAhwVwSD60CINt7PHvThDFKo6pe/jQ
	 0zdo/2hqkxpHtHz5MfTKNXyqP77uEygXToWH0YvYtFdoRVGqjea4d0n/Re3kzkLgeH/gN
	 +ez4fe/IhukmD4ftVCnKf1B03BArM/VoEHyAqrXohQsS10ZRmMMZGvIZeXsV1kEFVdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=A4GP8VYz;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7FA606A321
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 13:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7FA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=A4GP8VYz
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1223419f8f.0
        for <printk@lists.linux.dev>; Wed, 16 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797426466; x=1798031266; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kfp2JB8BOAjmTsrmtupNtTUC+dINRGta5BO+GYNm/i4=;
        b=A4GP8VYzTB8IXk8VQZlnXFZw/Bep7fzCI17hPCIYpRv1chBLEwN0HvZR6VUZh18vA9
         vSeG6/DoalYRG6WSTt1f7BIO0MNtI4IubkHpH+6mKJtL3T5xWL6tzK+F+niAhAFmcj3C
         JXL+xRrFmjWO+PAXpN/8dsDj4YTJTZd+XBMh50RjNXWLork7sYXGr8T17qd9ePm/Oyqn
         Qvzz46dK3jNhFu7/1vfIFb3FYkQdd1wDz501ZeCv8JBftGJEIQcNZfI1jB/LBm9UCQMW
         Ipex87h/2gUcU2tl58XHVyy4Xh48CPVWt01l2BQYMaywVH6akwHc7HOVLTogEsL7dWFI
         Cf2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426466; x=1798031266;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kfp2JB8BOAjmTsrmtupNtTUC+dINRGta5BO+GYNm/i4=;
        b=n1i6v4h/+xndgsT9xUkjn37UA1mWBcHVniUcbXttRQTdy+nL2RMy3dw3/PV23PEnsh
         mb72kPZvQaamHsaL+K98r6psHn0bkpLhAQrec8H1+8w9bglbCAqFOqCRYjTCvVqG5Xfs
         /kJThjE8baq54uUIWdIXmJdHWMwA2MYxwfGAFzL57ducP4BzfR1j9iH49wGvAviDSEIt
         BIXYcZd9L/ZE28rROE3wEYIxZhwp2ED+GdU05LGoCNLcbUmP+0tXDmhc5eaZdzjiR06r
         7JAp+aKkXZr1zFsCaMGxrPalAwveGqMdDxHFNy2yzi/pJo7cfsXEHCDib12jb1e+h1GT
         VSow==
X-Forwarded-Encrypted: i=1; AL+hErG4zAMtPSxLmR4LLwEAnsTyP96ik2yteejD0r/JdkYwqV+cFcjW+tQk4DOHr6fITyGKwO1+nQ8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGc4B4XXJFEXdV+HAWht36/gLO6N+2vlerA90EIWIbR+qD/Nrhx
	ijioNWJz9ikdbHABx3c7cBnP3UwGJmrhbDAjytEz4fQBSVZSk5C7So98lmgsI0E5vCc=
X-Gm-Gg: AZFdTZd/R/6/aI6hGlAjYn6TItcJZFtgFDyFBq4B2xpGH1cg3AihfXZU2ENxMMuUPDt
	ViW2yoBZTGlZS2fx2VHagXus1akSWro7RbXMDpVc/QuO2A9Hhm2P8U+jo1ThM/Q8boMAomhAwtv
	TOoTOdrckP9+JhVFU4+l/bq3BHubrOmBRWYAnd8X5JV1oTNw4ShGEzVLUnPqWDXrMVI/S7JcYmM
	80sr83zE6a6XShqo1oJpjyIV6MjzKWVDPaC65YFJ2qJHVqBiNcCWk04xcmRXBFg0qjqim+Hi8eH
	LBxFmRIn4Y5HUEIP0Dixnhm01N6+bFWaXHiVDw2/FHZ9XiXDlxPDoJeT9MJHm/mVWGIlYbX0ZYv
	PU2C7lw+sAZj25shfKXjmPafSAfCO4qp5KTzxdCpVmiHOG91dXmi5faE0Zu00cMCt4N4LzJ3e9g
	K+ufs2ORn7zOivedfbuskOEWvbYacgXqb+AKp3owmXd55C6YOV/svozYUiQAyXe/lLuFAhb6lZf
	tDt1yfuLE2hY+p9sZToGbgwK0lnplYIPAhpt3fk0B41ayss1IG8rJfEXfRXUDmrjbTsnlbQVamK
	ou7O0gtC/ux6FFiwXgfCFkSnAIXySnGvQjVY2I5DRBsYqUMT+/7I
X-Received: by 2002:a05:6000:420d:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4ea7f47fdb1mr5335197f8f.31.1797426465999;
        Wed, 16 Dec 2026 05:07:45 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm6616861f8f.19.2026.12.16.05.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:07:45 -0800 (PST)
Date: Wed, 16 Dec 2026 14:07:43 +0100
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
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <ayKNH7ysjjCKWmzb@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253307@kernel.org>
 <axtvvtUrDj1iA3eX@chrisdown.name>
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
In-Reply-To: <axtvvtUrDj1iA3eX@chrisdown.name>

On Thu 2026-12-10 22:36:30, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
> >fires on writes?
> 
> v8 only warned on writes. v9 warns on reads as well because Joel asked for
> that [0] given that the sysctl is meant to go away entirely. It does mean
> that the first sysctl -a after boot prints the warning, though, and
> 90f3c123247e ("panic: only warn about deprecated panic_print on write
> access") went the other way for panic_print a few weeks after that
> discussion, for the reason given in the report.
> 
> Joel, Petr, would you rather keep the warning on reads, or do the same as
> panic_print? I think following panic_print is the safer choice, but it was
> your request, so I'd like to hear what you think first.

I prefer to keep it even for reads. It will help people to learn about
the new interface.

We could always change it later when people complains.

Best Regards,
Petr
