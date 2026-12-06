Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595464;
	b=OJB0ba5tdbbDm7KT2UrdV1OLZ1LQxeBYtBARPGMATeYb8xMVadJkAA722FtReDEwT3s2
	 KSqTJoHvqsn4jdkI/YGvYrs3pCo4UU9rdFpkZXBz8VHgK/1tania/Gf+xtoJ7NOsi/7V5
	 9c9VCknib1WujJCOoW1+vSkZ2R6jaOcceTvlTR94Z/XIIrwzHXaQcvYNVVTWi8McIJnfj
	 oZIg4PiDwpGtvt5B/d5xg5GhPT+nZomjoaduLqLPYu/y1x+idbSMAeUQw9qh+jsRGbXm4
	 1PwOVYfk+l36a22VSmTPVRyuRYYJLwrIRt543jVEB2xeMXuiCbnVzkZR2QTl9n/liiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
	b=uxuirRsdlFz+9mP6JZx7OS+2mlS349ghqyZ3DHOXvI/hEij/1eTIcuaRlHXFGUVZaOJy
	 XGEqSS2IRaEmQcQJ8dWOvlKIjTYhgg8ABaT5bqa6iAKjWva0idsk1mvXnh/TyCdd4sm9f
	 Q/7O4GKnN8QIWLVNcwZf++a1XJbdvORO6kUKUcq1d1p1y/ukN81b+r7MA+j7FNdSnct5K
	 SA4ba8PVwuzmoP8B7xlQwiiO/U16oCJRHJ2sW05YSWqtEjzAHGy0sSrqFniFOJyLxKv5C
	 74wIJELh5+/5MDeqPP81ih4wndDYsyyzyhWM5HeFcDrFSb0+DY697kQOzJyGSgfvFcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XcOTPUM7;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E3C606A33A
	for <printk@lists.linux.dev>; Sun,  6 Dec 2026 22:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E3C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XcOTPUM7
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4c2da74c0so13147497b3.1
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 14:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595463; x=1797200263; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
        b=XcOTPUM7gpr+LRYqgIwT6EFxc4xCQ3VcY7sWdzqaSXjwWms7p/kYqI+iCTRu67JkDp
         yUZSR+ywpXYYAt2tUW6ZswPGDWk7HYrb+LYI/y7w8AzGjWBRtsYGNG6MBG7X3FWHkO8o
         +U/z7yeMDyLkyR2ABN+Yi/o5QXblPnS17xIIM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595463; x=1797200263;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
        b=U7AJbRwuObdiJ8KaOYc3FUhyMN5Pozj2hhVNyiFghQMZ+gHrukB/+m0pnTy7NKQ4sp
         jSkNcJxoi4NViBDd+bnrcgFHMzc5FX2OarYUvQsbarE5gGfeizvoOsFUz5LivBLQJdB6
         9+a/o3TJG6yqlvkDUrRbHkwklYA/8JUt4Xa3ckqUmZaQJ7gijWWudqFuBMwdwlhz+dWZ
         KrLlODhOzVXIptHsJD9p3tNGMNBQOAUx5CPPWanEZpkCd7kJDnuglOpeLGU3meAD+8QQ
         6Ktnh7Z+RLTzkYoU2UjxyKu0BvvkI2Qi4r/0al7LFkHjbO6Odef8SMGTZ39x2ILu+xSE
         Qe4g==
X-Forwarded-Encrypted: i=1; AL+hErGVs4TAsDVAj6/MYUgB5Mp1XlNlqvdGo2hQRCAVaITVfO2BB/Ee0lwLHjmDJuYCNC/r3ZAlkmY=@lists.linux.dev
X-Gm-Message-State: AB4q+uF4KvwPK3khonN9PnnQ4LFzhHevxccBi4V4jdzMqnEV2cbG32Eb
	k2KoSwvbBAki4RXPgBPFeOBFZfaeLZF/1yyI5zgXu0qwkp4ADifWs969XeZ/iVSxgDA=
X-Gm-Gg: AZFdTZcAXB3D3vL2hqGWTNv6pFaXaFNabuj4zd/LYERwGy+ipcME6uO9lRXlBomhU2R
	/OcB25tgjUlb3mUk82Oz+Cbmqini/dbXyTlDnZx7PP3kDWp1tEIKX3Cm/a2fRo9iSpggiX7UTMG
	aZgUMZ6uQAhCEVJJlsB67iaVR3BP8BV//OuznLPTcgenXheDsHtfBBbs6WoJFy6zPUFRABnj65S
	M1jE2YgcKO//gnu6m5sU1j+Dk7w2xbZHYkcYwW5ZOzuPXprxj2IVgHEt68dz3ugR5wf2B8U3jeI
	Y0lub9hgf/nz4uvYlEb80uCbEZLPoXNWT8rHxB2PTrUocVDp4k0BPXf+r7azO20tnem3zSdcwTv
	RU9J38b+9UXmvzBx5jZCGFwwzK9009AmI3mcqC201/F4c/YDPXjbwzyuZGQhnc1BaZzS7CzSmg7
	itGmd+jHuq71UxUw6pHHkz06cBb758lIwnK4ijdUtZITPYse7VdmRzg0tVdjOZIP9SFJNX1EJTi
	K9WNxclvP4QTXsN+wXXH4foc4CgI3VE09o/wBSFeOnFhUrzU/SuzIPk0j6sguR5nbH3irQgJaU1
	uT+1ZfZrLJa/4iIIrYiwqFCUtGoxcpIPQokwdxXGFrsNDLNRVaaGP9nAawZwKpEAOyJLB04IxDN
	VoapOrNQIiOPg6NLkUWZX9enZ5+BBuMB6K+rjCYxXxDrIuHRB+eavDUE8cXJ/8LlIgZFvaxr0J3
	5LIGOQCSNiwlovpykrra1KzNcUCE6Q/3Wxa0D8yk5Ae+9ZUvXW7gaPSkCYJoMsez/aiR0o8W9nH
	xF4MBKFvlI16+4C+VCfCPE=
X-Received: by 2002:a05:690c:c253:b0:8b3:2af9:11f9 with SMTP id 00721157ae682-8b660661e24mr31672437b3.26.1796595463219;
        Sun, 06 Dec 2026 14:17:43 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm37532787b3.1.2026.12.06.14.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:41 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:40 -0800
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 1/2] netconsole: give the console of each target a unique
	name
In-Reply-To: <axMmKtBfzEW00KSR@ashevche-desk.local>
References: <cover.1796410817.git.chris@chrisdown.name>
	<17873a1a6af2e6523697df22d83bb0a25b5298bc.1796410817.git.chris@chrisdown.name>
	<axMmKtBfzEW00KSR@ashevche-desk.local>
Message-ID: <axXfBJnlDDxHsGit@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andy,

Andy Shevchenko writes:
>Convert them to Link tags in a form of Link: $URL [0] and so on...
>With that, drop the blank line.

Sure, will do in v2.

>You should decide consistently which style (network or usual) of multi-line
>comment should this driver use.

Most of the multi-line comments in netconsole.c use the networking style,
including the one just above in make_netconsole_target(), so I went with
that for the new ones. The ones with /* on its own line are mostly older
headers above functions and sections, like the group operations one, and
I'd rather not convert them as part of a fix.

>Would __must_hold() also help compiler to catch some problematic cases at
>compile-time?

Only with context analysis, which netconsole isn't built with, right? Let
me know if I'm mistaken though.

Otherwise __must_hold() looks like it will expand to nothing, and turning
it on for netconsole would also need dynamic_netconsole_mutex_lock() and
friends to be annotated. So I think that's better done for the whole driver
separately than for this one helper. For now I'll keep the lockdep asserts
unless you object.

Thanks!

Chris
