Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042543;
	b=OsLIJPd68ZXTREPAgjqQ3+Ax6d2nv2EDBw6MzWZOt+j8Xl68H1kiZ309uio3oFwP+JL2
	 JO99/fnk2SSE2yLVyqwQkH8JsW8si0scD8E8RLCRvozE4jrVsVJLUF3jUwaROWq9pBZ97
	 QiWlTtHBTF08YiAQzY2G8lWvs19gRIF7oW5E0v9V1SiejLtgIbaXSwxpT6EBvgqcV8nCe
	 o3ZjudMQo6hYKqnfbiQIeFcKCcShWG7B7mkL0sPIjVBBen2dASQ8jfww6cvNdEmkx4/KR
	 MfTeGEBuV7cH7aR+LvjUi+/sq4YDRNJbklAd3axS25PG2kWF2Yw7Af0NQNCFk8HiUtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ki6z8kgsNgsfuMlhmoqidqdqOIM7124gD6HBkLZxn1g=;
	b=MrKnEGjVoqQqVZxR+7hOe3qqm4kn6Y6m7uJXt6D7IG0glyWHr8bOeO2UuuxMIjiyWm6f
	 ySAHF1uy7MqVq8RS71Cww3czmdltT6KmwsZFCD1IRIsl+NS0Y1WwyyyRUsAVTPgRtMEx+
	 1fvwj9nJe1g3RekTKtAD5dW+7CmPHjbguKkm1lG8+Ad1TuCYgSBEjdyNraFSgklPVYE/e
	 h3tWz6Kq2wcRX1ZZUWG/N1v0dTQ8fI7BAsWosA7xn45IehV7cwikZ1AmQKktfZan+xxJc
	 TSizlPnKqXKW2HDmPzOHpBA7DIIGcYRp/JpOvCqT7FEhleMNy5G1X833EPykwuWw69w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=YXL9FHmK;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C121B606A31A
	for <printk@lists.linux.dev>; Wed, 23 Dec 2026 16:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C121B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=YXL9FHmK
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so2328309a12.0
        for <printk@lists.linux.dev>; Wed, 23 Dec 2026 08:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798042541; x=1798647341; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ki6z8kgsNgsfuMlhmoqidqdqOIM7124gD6HBkLZxn1g=;
        b=YXL9FHmK2m0naqalYPEFOmmx3tBXnL06ZKTnFx19GQ1gpnN3lSpn2QKcLzuFtRwq+Q
         KXUogYYdHxxL/VlvBqPCxT7UYxCcS1/l35WaW2pOUNKU5sLY1vWtkRAHufNzr8xbWed0
         JlVNK4vT/SnK4QgHsdw6vJQ9wu19Ls3oG8MG4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042541; x=1798647341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ki6z8kgsNgsfuMlhmoqidqdqOIM7124gD6HBkLZxn1g=;
        b=RJVDB2o+mFqF4DfoIx8gW2q4ys5t5eel0MrlUQvRNjLIOfDrUWAudwLfmWIxu87Phv
         KG2MFIq+icgi3UWICKqVSd0SJlxjEzjeOGtE/fBWCrWpXTVZVzEkg738+e17C/JiGcJa
         OD9ELeKlodNCk7MAKJ7w63ZT9EZvafIUGhTuIVMZSPZGUzkUXBACEYKOKg/NaIXuQsK1
         Q75ydbEDNAOJEhzzTd3HbZprBzGrMyrAElvCujsS3hcfgKW+fL0vbJHOkDy6IHSG4DWI
         tXwj/kTYXuKUsprWYwvIYjIxrXDrm7FbQf6OpyE4a3XVsDvMQdA3DkN6G17KszOCeTpB
         XzuA==
X-Forwarded-Encrypted: i=1; AL+hErH7fChTvsTKjAuP0kAEGLPFSXy/3H493Gq/HDjboDH2cTP9Te6sUlFGfFop0saaGPkSVnyMQUg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEMcoXMwHre2hTJChiEQQgd2o18U1r4kj3Qdwqalop8s+TI25vZ
	a3Sbpp7CJhpbLTgcgmjXVGvp3WrTTEeQo8derJBiHkSipPhKB3Cxqc3QyQG+kHFhirQcm8W7nXX
	cEefh4tE=
X-Gm-Gg: AZFdTZcCIUeF4yvh12ZJwKrJEYhUQZuvB812VCYh/tR/pCeJbQ6p35f5J8HJlolVsvm
	PuWM1HXsn+axFo4vmpe68SOUmRgeanII+KPX9F90mZb+4gPPPjbjYEf/iiXGceQWMqjomrNokSu
	SAdZEgSIrcJ6covAtVISKXKXvPzThMqhT521pOekDyBcShUOty3w4rM2gbYAynKXWtgk2Nhf1na
	J86NvVvU11FBVQYJq9lekSXugSz+Gm61uv+ashr7rS9NqLbSMQzNnfYrLyx09ZXQqamzhBy8oF1
	Za149dYKNC1yz2d7Mf6MQJHykfs7otpXMCWrmEEkSXqEl8ut8WU/cYMhyHGtTAPbbY0pO69mp9B
	vFfLn1ndGIKZ1DynJ7amqgcFKyPidsu0ohOsdtO2+LPq4uT4dMsbGMNizwg6kZdclR/5uT/8cbq
	xSySUbRy/V+j4prrxL3N2HhljZhSm+hmkI7x8hJtJc6GM0l86umGbDQa9la/uBJtOQSJGqjLLOY
	6OkF7mK4Zrk0hBZD6y+pBirGBeLLUjhrVrh1wZV4I3CHwx0bPVtyhGndi8JqJv0t5UTztosqpmd
	1R8xjSrsfgy09nPOGZBu/0bxgVmMvjHgnGnw8mtpHKmy9t21Rlz+v1i4l2mg4iVUHD2I36uazDJ
	oEY34slGRLwAaMCwjhNBpe3l7
X-Received: by 2002:a05:6402:1cc5:b0:6c5:4c04:3919 with SMTP id 4fb4d7f45d1cf-6d300559a30mr4101875a12.43.1798042541071;
        Wed, 23 Dec 2026 08:15:41 -0800 (PST)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com. [209.85.218.54])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm1844728a12.4.2026.12.23.08.15.40
        for <printk@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 08:15:40 -0800 (PST)
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566eb60272so328938966b.1
        for <printk@lists.linux.dev>; Wed, 23 Dec 2026 08:15:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHKKYVaw73rfjAxDhyfV2cRm2Qwr0fayo77X00Kbkor1xAd02w7dGhN66JnnUp9v7/CCtOWsT4=@lists.linux.dev
X-Received: by 2002:a17:907:2d23:b0:c52:5452:10c9 with SMTP id
 a640c23a62f3a-c59ea81ac68mr425987266b.31.1798042540345; Wed, 23 Dec 2026
 08:15:40 -0800 (PST)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz> <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
 <ayvkYvMHUaXayMX8@pathway.suse.cz>
In-Reply-To: <ayvkYvMHUaXayMX8@pathway.suse.cz>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 08:15:22 -0800
X-Gmail-Original-Message-ID: <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
X-Gm-Features: Aa3M54p5v6C6qZIxhbRSfGpYeuRXlzSDLhDUTWvnrBG1qn-TlMl8Hss9lBOAsFw
Message-ID: <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
Subject: Re: [GIT PULL] printk for 7.5
To: Petr Mladek <pmladek@suse.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Ogness <john.ogness@linutronix.de>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 07:13, Petr Mladek <pmladek@suse.com> wrote:
>
> In reality, I see '%pS' and frieds used at nearly 800 locations, see

That may be the case, but I am *not* willing to complketely break
basic debugging infrastructure. No way.

> Note that the hashing still can be disabled by
> "no_hash_pointers" or "hash_pointers=never" parameters.

Totally irrelevant.  By the time the oops happens, it's too late.

This is non-negotiable. Oops output DOES NOT GET HASHED.

Distros already limit visibility into dmesg etc and doing other stupid
things, we're not making this even worse for some bogus reason that
isn't even relevant.

KASLR is purely to make  remote attacks harder. Anybody who thinks
KASLR is relevant on a local system is very mistaken.

This "hash pointers in error output" is pure security theater and it
makes problems harder to debug.

                Linus
