Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287790;
	b=uitQd5Lh0D6EhY28HFrkklschPcqELG57HZkwP8m5ZpoyhkkymkA/JuWn0YI+m8qyUDB
	 rPqalbek8pV1MJCgln3rwEYUNu9Bd5mUAbRiZgw5U5834WhF29g/3wYgpeI8bS2z7RiZ+
	 quDd850G8xtekXGu81NG8prGSZH+wpt+lAtwMHR6kjmzCIQxSGJVXzki9bv03N6IP8n1m
	 t8xbZ6crO1HGCigWSsiSPHiGx9zRrbH35ite5QLqa97j0uMOYZqJWg/Ps3vQzeejWBHkN
	 LtLnbFJum3kBCokYRSPj+trkxKArf0QqDnVZDw8o3veL9IuYmARdp28U1BP5g9L7fxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=+JZg7cQovzz6qSnKESps+deQNhhlylBen62HTL5M2/A=;
	b=dAJjE68knLDGX/WsSCJlYSIBoyc9hSUyD8ooAOEe0DL/z0Hj3T2EN8Xhbq6dpl7bEebv
	 e7lWZejGB0y710Q3HbwAJVReAx/ztadbmsLlBJwWzLjbXgdYTRW/At6Ob5398QytZRuG3
	 94iOnqeLvVt12uBTI5t8MAAbaTNPkjLTGW/LF4md58gvYIJg8iGPeGHH2yxwFCDJOL/Wz
	 5DkB9vpr+Ft0qPL+T4QTmRBo5dZIgbRcj1zSkRmy9AytU1r3YXDPqRU/69BruSsBNWkR8
	 gSkUGnKz1G16uOd2dGrOwqsyfabyK9kEZbJCfxwnyVP6QaJMR9JjpuhnKfkAUQxz1nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hPmvZkdS;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F398606A31F
	for <printk@lists.linux.dev>; Sat, 26 Dec 2026 12:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F398606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hPmvZkdS
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so422255f8f.0
        for <printk@lists.linux.dev>; Sat, 26 Dec 2026 04:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798287789; x=1798892589; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+JZg7cQovzz6qSnKESps+deQNhhlylBen62HTL5M2/A=;
        b=hPmvZkdSDhRdCqe8llY5yq+Vfuk2ftm5jMP8IZotcIFKR+KrsXUochB6kDkKPG7PI5
         wVE4U0WJSI8KB2Rf1O7eafb3qXUpx8vtb8eBXEYo4LrIymmLHU/80ZRg/FEkKqA+xZdp
         kDEui62hr4Su0GPcWvP8sHUoOsObfblTHgNSE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798287789; x=1798892589;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+JZg7cQovzz6qSnKESps+deQNhhlylBen62HTL5M2/A=;
        b=T1FNmj9FSFPsVBvStX3MSFw/y4tc42le9lKlvDXIOC0P8KzB4lS9xXYncFcvx6QW1Q
         VxBpGJzWVD5H55i2cae0iobFYQE1icIE6LlzQFG73zsH2VAukTIAwOEe1SyDzp0zHGCB
         5oikw9i8XUg7IX+DxyGtL/XVtvjpBj6XTwkNYrZIT7LFT2zg5J2tlmvq1VzKkH+LKlMO
         7WXkaGLi/oVxzQUee/36v3TXkrfFbcGpegtiDYKrf3RYCdfVSIx0o56J6y1BfZYYaZ41
         twpRQugzVhMW2dAx5ZHySTCD6JbziI5aU73lF3jHwz2+kfpclygMwJIJ1CI4b4v8xB8m
         a2Rg==
X-Forwarded-Encrypted: i=1; AL+hErEHZ1lhGfTipUVpDjk5e33tJGe8GkQR5/APPAHWUSy95zBwnkTuuud+wdRcRA9AfXXu6tJimZs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHU9GlWcmDo29e0sMohzx6BNrTBOJSs8fSZZl9PnB+dJBKVY+7t
	AapiOIlpfr3sQt73tJ+aNwIa+POq2ZDozzb+H7fv+sCpik5xc7wjDeY0vr7RAsJKgrQ=
X-Gm-Gg: AZFdTZdm5sNOLvvogieOOQ8Ti8YjxIHeJr7Q6S8U02isS5TUvJofRCFbrkOuzsG3Dxq
	yzg8efIoH7To16yLECne3DfyzRGZ4neftkOLpiuZeWkFBmK9SIgA2/2IZhWNksA8IV+PACnflIs
	l8Hx1HOlnQvkNitBPTSLOtNdrNrvf6Coq7NYkseD+Krv0rdMocrL5bs6w7Pib/QXmbLxbpod7Mf
	LwV8UZs9oa2NuLhGXCorGYsdtXYkt9FBJ7FLCq4rLTFbqQL9I/nx55SVdZtErBxvEdXEFEEKD6o
	CNWwPYrw1A/oiCu5n3o6XtYvrTVnVdfoiFTCt4u9MgWJqHlmRFETU923wOXK4ZlfaLHV3TUQk0P
	IFFiQY52uP/d3Caa18kk7hLF14IeuBlveF2e4rWUZLJn4ZOOY45kNUVaKRIAT0eHWKjQPWyFAn9
	dNCMSs+suj6viRp/6jH8ln6bcxXnhszwkFz+KYwRoxoF3BHBa0Er1vNpajFWql4/ToX2JVnoiiH
	NBshzJ+1YjfkZdCPpzszlZYxaqFtqtS/vi+uMk8mXJxZEAVm0OdyQz8FPpQlqTi0uR3GgZq7Eh0
	OcXyI033WnmDwuaJZ2zsBt4aSvu04nxqrDCeFC0uWrxWCHWDdiZD2C8QHB2STgMc56AMAZE21cI
	EpFj++R1oddSsdyrfLBbshS50OxONt7+lk8RmeLRvb4wZ8gwibcOg7ha0xzpucWkZrhekoth6+J
	+DEUChe/+rEABeVnssrCXkoa9J1F4RVwd3l75UXgnze2zzaWL3kRqhI4EDtj+MSjXtNQ26i5Ey7
	X9VaQ5j
X-Received: by 2002:a05:6000:2301:b0:4f1:502c:cf73 with SMTP id ffacd0b85a97d-4f1502cd1a1mr10522982f8f.0.1798287788833;
        Sat, 26 Dec 2026 04:23:08 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a04::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm25402082f8f.18.2026.12.26.04.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:23:08 -0800 (PST)
Date: Sat, 26 Dec 2026 12:23:03 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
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
Message-ID: <ay-xpzxGZIHxrYce@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <ayKUJxABGgdCBE_8@pathway.suse.cz>
 <aylC1ISoM7C5ECnq@chrisdown.name>
 <ayqhaP_JnQ0W08Bs@pathway.suse.cz>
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
In-Reply-To: <ayqhaP_JnQ0W08Bs@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Another solution might be setting the "ignore_loglevel" value. It
>should have the same effect. And it is just one setting so it would
>be easier to revert.

The problem with ignore_loglevel is that it wins over everything else, so
after an oops one can end up with dmesg -n and dmesg -D doing nothing until
someone clears it as well. That would also hit people who don't use
per-console loglevels at all, while ignore_per_console_loglevel doesn't
change anything for them. So I'd prefer that one, if it's ok with you? Or
maybe you have a different way in mind?

>But feel free to leave it for a later patchset. It will take
>some time until people start using the feature, ... And this
>probably won't be the only remaining problem.

I'll send it separately on top of v10 then.

Merry Christmas and Happy New Year to you too!

Chris
