Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996983;
	b=SRrO/Xmjh6tdc6JgNlE7OwzXGdOC7mALGQ7DQ8shJ1NSpfdZTrDcJXXo/It42OCvxevM
	 NCTLGgmOq4hHsZ9RVy69zbhoASwXJstxm4a5SzPktXQU6fqjOegHc8ztdV4af68KLW7dy
	 BAsBEKVHFYf5AY1taAhq/pxHQUz0nLjreUBLAzX9iPUzXG2PvVlmBiMfW6h8z4xxNINTa
	 Y80uXW+n9qpru4qY3wc1esh6z5L/KveIOXbbOV2IR+SWJtOWe3DXbiUzAiRaupXr9DiXb
	 qHxATAWhLqMC9vOxHAEHbgMPyahfL0RE8xMtpCY0MHDk0yshRJn3K7G//3+9dHeKR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nxigdO1ayG8qp+xVXX8DeTmohZLrYAe5Pqd/ywDlybs=;
	b=G/IW+Axuf0ApyugpWb/abJXBPa+HfLyQ+3nkwQkEeEKm9jUjvrSN8ltyDVNGlPjg4LJ4
	 8+UJAyxxpHmaNhBfEJC+ojTXnIQBc+1kP1Q5Q5jqqtF7dXhnsnHZ0WTVg/I+Div5Pz33A
	 zfSAIczZnfC4mb91hn6VgpIgkemLrzidvEpjWVJvgjIJ0oYUThTLtRCKPbBFnCECn53Wg
	 ztsCGPoXaKfW73L0BVnNbofI+MAn6u4TZdori5ruJTPd2PejrGpciwBr8G8eQhu3nYF0E
	 2MHwxNH/6gX+RDncMlymIO/wm2rux0B6zIiKd0bBxxanasmLlfnxibF8oikHAJyd3LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TQ5agVde;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AB8606A329
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 13:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9AB8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TQ5agVde
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so521427f8f.3
        for <printk@lists.linux.dev>; Fri, 11 Dec 2026 05:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796996981; x=1797601781; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxigdO1ayG8qp+xVXX8DeTmohZLrYAe5Pqd/ywDlybs=;
        b=TQ5agVdeDS7rxxqtYt0bKbQcE41U1AOFzhJJckgjhc21zt+kDqRCtiXU1k/iJqTz9L
         XHSqZhluyZll1sWDPAP5aA3SUDYnZI6tLAcUWppvQebybfZ0Thb2Fg+1tomi04sthQjY
         4ZdH88WLWXmIfcVsLFzaHwp+7DL0nFBpIKZfk0skR5tgnEwBkLTpgJothT6LrgYlKO99
         DGWJIvzf6VrSuXLUC42ERNpDtpJWclJ89lzZhnjWDogOe+nAN3WK1ObR1Ixj/p8DbLZd
         IfPgeIu7xlXFjt81JWIIl9AXFToPeMt8sIR/udd5FcHd9JfQS+m7MY8qGtQXFaire6mK
         6wqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996981; x=1797601781;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxigdO1ayG8qp+xVXX8DeTmohZLrYAe5Pqd/ywDlybs=;
        b=FEwu1BOs73X1jnl2Z/hkw9ztHRlzXPz1vMOpx7mIKaYIhHtsvuIMvusa1r2AVD6bHr
         ris3E2HKqfW66b3xp9hC59Jr2an4JIfqtkfPFjYn37fRqA+9kYVzemjBjaKEG+y3L/Lq
         YKbZQ1c4PnWylPflyRL1UJlK0hhWUaiN285bI6H4wLPVDzNAITl/vLkTigNYtGuQuy6z
         KilLREC8ouuyl616aLZYXBDppcCAqkGIBCIIX5+IZ34UtKgAup4BDS2G6lWPwhn4iKjQ
         WF+wL9/ZOXnHiWnyo528PIrjlQmJFejBPGE3sz8x8VtzqbBi/hLydRAkKjl2xsqSztxL
         yStg==
X-Forwarded-Encrypted: i=1; AL+hErGnsa/vkv6qQyJ6m86Za/1MsrcVNYYq/Io15AbGr07FmgHgeZZ58k45qmS1Ab+RQ+/ih6N9uvc=@lists.linux.dev
X-Gm-Message-State: AB4q+uF5x/IJSBJTaGWAo06jLK9Lpfuq0XeYPKG9XeOx7GMu60q9Cj9I
	vEFzRByWhMF33YtbxEFQej1XxQ1SEbTxUW4OZgNghRN0/+sWzCiVxluHFiAkUsIepzFrUfaTaF9
	ZTRxN6CQ=
X-Gm-Gg: AZFdTZdw1K9URgmIC9vk3CEEWDU8apZqAm5bHEYDso1KKQbq3Em5VOorJ4+h4TrbROV
	t/xI3XNEQCjrnOUwYXQBglbJEowFLdOgCT26sk8qpQ2LOo4URBaI5u8o7lU5fK9jkwEYqj/QYHs
	8Ojno+N/uDWTUwFOUbapYFkqSeudlyVcSTjdGLnM7N4IG37QKzEGKHJD9LsmqW97aMnCh8xxmTf
	laOnz9SHfqe11zO885qRfLIQD4pIGxl+2ZEcrWeIiuskwyEce2kQeptKq0aXlcZ3CJegUd2NatG
	8HKjaKu8+xCCrY6o/lQW+XumpwezmfCLqv6fdCPZT5c/T5aRIHVLw+hqsVd5Suvnhahbp9/6+q8
	Nu/ERHpUYM+vTOQd5/sxWTNDK0pintvjPz21/92zapBEt+7KPE+36muZgXNta8Wig8earD29ZQm
	E2e749FHFNmw/+w5c6XTSnWEL/E7yZdx3njMXIG3gRbef1uKJc+ymhosaFJfjp0tD6tsICluP5L
	xjhrUcMzVu0aQQuCPp7lNsMi0oWthtA9H8VvA3DK37xPIh91jY8z3FNw0eHNoXkZDKslZ0/7hfA
	4Sq0pnqivfEHjs1a2K9h
X-Received: by 2002:a05:6000:2b89:b0:490:411a:1eed with SMTP id ffacd0b85a97d-4e33f5f895cmr3235714f8f.39.1796996981278;
        Fri, 11 Dec 2026 05:49:41 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm6139567f8f.55.2026.12.11.05.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:40 -0800 (PST)
Date: Fri, 11 Dec 2026 14:49:37 +0100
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
Message-ID: <axv_ccy3S-cfTG8K@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org>
 <axrdlRWteFEe_aDw@pathway>
 <axtvqROYYdIx1fvQ@chrisdown.name>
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
In-Reply-To: <axtvqROYYdIx1fvQ@chrisdown.name>

On Thu 2026-12-10 22:36:09, Chris Down wrote:
> Petr Mladek writes:
> >Good question. I believe that it should not be a real problem because
> >the boot consoles usually have another name. For example, the uartlite
> >console:
> >
> >    + early console is called "uartlite"
> >    + normal console is called "ttyUL"
> 
> That one is fine, but the report is about liteuart (the LiteX one), where
> the earlycon and the console are both called "liteuart", so both end up as
> liteuart0. I haven't found any other driver which does that, but.

Ah, I should have searched better.

Hmm, I am afraid that we could not change the name easily
without breaking the backward compatibility.

One solution might be to add some suffix to boot console names,
e.g. ":B" like the 'B' flag, so it might look like;

# ls -1 /sys/class/console/
tty0
uart8250:B

But it looks a bit ugly. And it is not consistent with

# cat /proc/consoles 
uart8250             RW- (ECB p  )
tty0                 -WU (E   p  )    4:1

A better solution might be to unregister the boot console when
a real console with the same "name" gets registered.

It should be rather easy. And it looks like the right think
to do.

> >I am not sure if this would help. Some parts of the sysfs removal
> >are asynchronous. But I might be too pessimistic.
> 
> From what I can see device_del() removes the directory before it returns,
> and only the release of the device can happen later. I also tried it with
> CONFIG_DEBUG_KOBJECT_RELEASE=y, which delays the release by a few seconds,
> and a console registered right after another one with the same name was
> unregistered gets its directory.

Sounds promising.

> >Well, we might solve this when anyone sees the problem in reality.
> >It should not be a critical failure.
> 
> Agreed that it's not critical. That said moving the call below the loop is
> a one line change though, so I'll do that in v10 unless you'd rather I left
> it alone. It doesn't help with keep_bootcon, where both consoles stay
> registered, but then the warning below covers it.

OK, let's rather move it in v10. Especially when there is
the name conflict with "liteuart".

> >We should warn about it. It will help to prevent introducing conflicting
> >names in the future.
> 
> sysfs already prints "cannot create duplicate filename" with a backtrace
> when this happens, but that doesn't mean much to someone who doesn't know
> where the directory comes from. I can add a warning which names the console
> in v10?

It would be nice.

Best Regards,
Petr
