Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866162;
	b=sWhlq82A2K/WbENOdGDwaTz3XKfkj0DLlMj14fJG9CNcUqzs18yvBYDysnfLE0C9tfpm
	 XIxq2NjMEZKp1WEsryMHH/9MwYvGT0189VIysiRX31H6d5tnrZeJ2oxQWM0S3jHfa2KmQ
	 8X9KrZ6zGgFYouxCbXirlHEber3oxckFs3BYEeto9CosRQcoWkX6+JQtEN51pi766jjS6
	 Ry0UP4JvtOoSqgSkHnGgQvgVqNJ1jvyZ40vAux6NUHD+0WXLfJ7/YcuXxRtEU6WbvXXio
	 4C7MmmV0Ro2OCTWH+fPXW7nd/18PHfTGuHqn63cFD3wYuTmpXnE6bQxZcR0wfU5/Eqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QEjibs0w54k6Ks+yyJMdKUQV+/krx3F9ekOpXNs2zuU=;
	b=YUJ4pcOzBnq2VLmfZmCDg739aKqixio+fzQrJ9FUumTkGntkyR7F7ssuwoLBd/jRyIfC
	 u1x3dcKSXjvrV6Nuzjgy8kyJUNutCrnV0bRBlKcn5yqujBoj9nexQckyPAlKMJswBmCh7
	 YsicTOgG6PLHInCx12KFyvwaf74rmTdGQuxCkyIDAAqFKR8Igguhzf45ND2BH3d9/AVhx
	 EnfyS6pEvtshwm6CPfxoew4+tsOJanLNIusWj12L2x90q9ZcvwQPrJ8Oqv6mvmLksPjqX
	 EEBezo4Bxn56b46iJYynXVA+wtI3IpbH8c5blE1Z2kQ8xYHa1E1Peo/4ObQvUqI7oMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="qgB/qonq";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E38606A333
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E38606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qgB/qonq
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so9937525e9.0
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866160; x=1798470960; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QEjibs0w54k6Ks+yyJMdKUQV+/krx3F9ekOpXNs2zuU=;
        b=qgB/qonq1d2gi0nLqURZnXJ+KpV5GLHA6pDJ2AFUlU9O2frKe30VR3eSgfP+T518IH
         4V0UPXMyC7J914UuP8QPx2ajcAni7tz/9mEJlhR8pm1Wh7nAqedtEmgg5NIpHNPkBXXQ
         n1WEIyTlUi0pTukLiLo36j/JI7XBbdtBWfm0Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866160; x=1798470960;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QEjibs0w54k6Ks+yyJMdKUQV+/krx3F9ekOpXNs2zuU=;
        b=wEqPY/CefvEF8jgvXJS1XbpPy9UQwPTixk1DnS/r3PIN30R2+6BZVB8BWqreln3foP
         +ETCtBDlhzgjh6y/tm/x3L0w+H4nkSXJSnChbG0h4yq9sN11lGTD6aBMKNt45dngJjWz
         k8dUua5/rzC3qHKRK7TVGMSrHOFnTRFCvTCCEyLqOdQtvWOJdxbf01Gt8WSwI9Xpbz0H
         1PR69kPyYcSndCHTLfmCUyNiAj1JBcbU3ESdAL5hVMNQd3XN5lhPFWKbpbwakneZsiO3
         getuQE5/E8DUIzfGNNLlIB+liA4XrYE/lSrUfZjEiWQuVCDY6vdrrr89OyzwxnsFqHUr
         f80Q==
X-Forwarded-Encrypted: i=1; AL+hErFoVCdX7ksbiGV6sS3WPtchEU0fSj1V28Pa6yCDBlWb9NtCmwYLtUAqZVvCXXBLlDViVTrxqVA=@lists.linux.dev
X-Gm-Message-State: AB4q+uG+Wy1CR7OOjnAJtlByePyHbnVPnKAWGmTDmz/GfETcV0miwgZt
	Dri7hZoPeNZ21chrM71z9/CEBKoiYe1FrSXscECqIG6EH4y40782+wD6MP5miSPAA6I=
X-Gm-Gg: AZFdTZeyGq3amoGRqOjvEAUUCsmwXXSSnyIdFFUMWLGV6CyVbW45B2e5glIx1WdTik+
	y7fQ2u1bHwqnaAnAITh4AOhj0D+23Tfy61zMISDPn/SqkJgVSceO8ezeF3OP+VVRYD2xGHeZn8I
	RLw3EJtnOEfppJkQzP86kkilEqZ1vwqmcTASvYkFUcIx4FJDU4RkQ2sxC9yff9U0GAN8djM5kYh
	GiDohfoLkLDrxayd0mmCA6BVQ6YLpVEpNWTcw/iYGlZZo5ENIC33/4xtmOlHvpTTuk9rrOsRaxs
	/3DgsM8ZaNwKgdcjDWPDccpdASP7UERSzf/G3+rXAJcSREi/H9ujcZo3WKc2Osz3oPgz1UYi+Su
	gY3Xdi96aM7PqIM+oam5tqR794+MU2d4h3uX651lvOap25c9WK7CD8INHSv+tZYm24E8GuGrS4R
	P3AlikicmDcBhl0tDkMT1WLk+deed6Cewl/rZil+ubqMEYCvzk7duu1PMPYdkBZT8dbHolIh7Wj
	9WOVJskM35SJ/NucYIOd8vUuw4RRruov4yise3hBGlq+OmdwCs5QssOr51LtzHkIkJvtGAgyn0u
	3I6dk/tsthCl/SEhBTLzUADlchl0avELxUcYcSraps0Etr69ihkLGLhYjqSJHD25yFFtyV85QGB
	5id7xHRW794ki/qHCZq0Na+8Yuj5CFYxsQf6pkuGeg+bmKa/6YaWfdwcbfW/Myc+46oPoHm1pwe
	FzOYdX8kQtGVp4DtSXDy0nwavzqMQjbEUx+PUdWS3Un2vXDJ9va390ydYyLstKDCWVOuKng86Ub
	c1NH1Nb93I=
X-Received: by 2002:a05:600c:1394:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdb25700d7mr133803215e9.25.1797866159590;
        Mon, 21 Dec 2026 07:15:59 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm201617655e9.10.2026.12.21.07.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:15:57 -0800 (PST)
Date: Mon, 21 Dec 2026 15:15:55 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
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
Message-ID: <aylCqyo5cLfE7rKl@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org>
 <axrdlRWteFEe_aDw@pathway>
 <axtvqROYYdIx1fvQ@chrisdown.name>
 <axv_ccy3S-cfTG8K@pathway>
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
In-Reply-To: <axv_ccy3S-cfTG8K@pathway>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>A better solution might be to unregister the boot console when
>a real console with the same "name" gets registered.
>
>It should be rather easy. And it looks like the right think
>to do.

That sounds good to me, thanks!

One thought is with the call below the loop the boot console is already
gone by then in the usual case, so this would be for keep_bootcon and for a
real console which isn't the preferred one. Should it happen with
keep_bootcon as well? There a new preferred console starts at the next
record without flushing the boot consoles first, so we'd also have to make
sure that it picks up where the boot console got to.

(This also changes which consoles stay registered, so I'd rather send it as
its own patch than fold it into patch 1, if that's ok with you. The warning
can cover what is left in the meantime.)

Thanks!

Chris
