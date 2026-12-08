Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763349;
	b=fuYldp7INvDwI7RPP4VxXe4hvcTiT++lw2eaPfVHR7t0PivN+oFbt0sKQegQskoCrQUj
	 iucgKbEHt8qwx0cRvdtL4RPW6q+CM7TRli0F1ykrA/uDCYJOyi1fvBI3Foy9TOzIL8z9r
	 Rfe+7x4NkVFUmcOQJxpRamJwzFETdpLmU3aANl78iQb+Y2/EndszEJ7gw42kXtMebA0UX
	 aEKUw/zQG3UZXmrVOO+a8+BxczNaUcAH/89+aMqv9x5rTLYbkvatDsRQf6nAQAvW7ZJoL
	 Ji9z6MVm28EEhAhSe8Mq0FegpxoBA2tBe2Ls3u5ZUmoJ6ZxM4BWgW7hDBO/cnTLdJOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
	b=NKBB6eqesZz/nWMcEBKhIo9dmKazOJfaeN6DpUSCM17f0lKAdrWiGnvZJJHMEmyxIS4V
	 fhfl6n3haIZRbKuhYUpOBD7I96UVkTc25eLqP3eDyBIXYB4CJj5UWjql9iAil6EXq9er+
	 9uct1vFELbUXMhgbRlizAq7NScKJum2Qu2WNwavHrqsKUkZTejbv8DMyGnpnWOaeZ3vmQ
	 k6G9K0YhKy3cbdd3C8ZF+29iDD0U5ifndXol5tW6SqApsNh+NrmRK7P0J6G06lNlxaegf
	 rCeqUAUoo4IPEyESgjTO3sdLNqi/mKgi+9Y0xBmrcr/+Dvd/1oi8rntqhchnMA0OfwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cAbtaGDu;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC4A606A32F
	for <printk@lists.linux.dev>; Tue,  8 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cAbtaGDu
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b360828905so2951927b3.2
        for <printk@lists.linux.dev>; Tue, 08 Dec 2026 12:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796763348; x=1797368148; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
        b=cAbtaGDutASWQVQ3/njyyPSnRn8hlfmhewOFqYesnS259hhX5xajlq3qJdHa+J7zkh
         O3gtp/rckbCl1VLJcKShLGlh2F8GjeRWvOHi0s2rJIENRxBlWKl3ASwRJn4/pgIWHB6r
         Gl9s/gc/AuXKowai5p1huF5nla4guqGfnfsQY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763348; x=1797368148;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
        b=JbnbGyluKWUPOLX8KyJpDczngUqYei7ipNb0VdquFNXl0pPMnm39t3uSDCw3qzvbPn
         D6UY5Dv0JbbrleV//g1uPD8LOdIlfk105EgqNgdtRbLQn34CSBP5MDrZ199/fcBoEF0v
         eP+yQtqHPcB0Ckfn9Mpoc5iY4ibKOYO1cSpCPh+JVJ4XO0qsJhEPn7hzpXNJNG0Mdy77
         23lmZIb0ZdQ+Je3iF0hdQ+aZofPSFrC4CyM9vSPYx38bsGQCd9QJq09/5KY0UBonLHG6
         CGINvPXnwQVZnhzObuUmjlmHSfO2rI8p2XJmUprpG8x3He6hqo7SxyjEwIaQBaaZYpiX
         s9Mw==
X-Forwarded-Encrypted: i=1; AL+hErGLrspQAMItSyT23ZrAEVrnIHCZ5g+D5Q37OOkeSjJ1dOpMUlxD35uxVkhq0dFeodCNBTHo6UY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFN00y2/pi45gBfKhWvSySRy3G8imKaZh/8F3Zt+oTUxyeErexy
	MVkU6TgpEPeUwrkm8aFQERDqDl7MRLs63ALaOD3TsCKAlLZnc5lGClmqCTC3V3YKftU=
X-Gm-Gg: AZFdTZeTIEFBa9VQ5pn4Q5WRdP+7YTbQGEJCyXDPKuZ7MLUQed1t9TTLjAdgilRbsyG
	T7fShz087dcs3X+g1Trw2WkjwEN8ERO3WdkaIVBAU1XqE6yFOyjiRUVNhIpNODzBJVbF1s0sBQ2
	WWe/EQZL7PrCwQM75h1FFNqPADkN/TSes0piGSDrjNra5LBnqwDP5imI92+i0b8jmSDetoIF+Db
	O23tSHvwiIDBTmssZq2+NA9hSO9KMfg/t9qPv1AsrokvxrCTvRA5ANGLLidlr49zronwnI9IFHE
	IcY6UzDCZNFDvL/++w02t9H5YFb+KrOB/+QTRwqbJMyl/HKIHRwGt2HJRW63eMIdPu0fqvMhfRv
	Pi7qOn7PDDKdq63KTglQA7JYcImAK2iMffT/lcRbRX9ikfWC/hioDL/QU+chzZIMu1+OAQGFV4e
	GsTAq8UGq3ccNumoKCHNaNZ8wNGebQ1JGAQOi7C9IdtV0+bEzM2spbUnUwLCItGodklq5/92ciJ
	7QvZlUUN9seFiPngUNeCJNQNaWPg/nouHHzI1kso013dWu3AoZiLF3M4+FESWQx7fqi/LG3yYiM
	onYBfjxbK58cKI98VFLmEd5a/M5U1JNKB/oh81R3tDQ1caybAwO7MZ62y2qqaFI7M6Rhweoh7Mp
	ReKdLIKrgYdHyI4B4Q4fH0axraK5wxJld8335qlB/WKf4FV2wgX8jdD5fA5CFMYSrYxZPdiM8qD
	yGM0vvPO1FKDe8/UJleRn3HWTYZHs2JgvVLRQqBFvDf5psLT3043GgwGCNbaaBcIYeoMls24YDS
	enyUm/avE9w5JrXywWk5n5uOomobNnOOBWnIkeg
X-Received: by 2002:a05:690c:dc8:b0:8b0:a957:80d4 with SMTP id 00721157ae682-8b735a974b6mr2154437b3.20.1796763348410;
        Tue, 08 Dec 2026 12:55:48 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm1078207b3.36.2026.12.08.12.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:55:47 -0800 (PST)
Date: Tue, 08 Dec 2026 15:55:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
 senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when the
 list changes between reads
In-Reply-To: <axgt7TJnJyaQZnia@ashevche-desk.local>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
 <axe8fqVW2WhYbG2V@ashevche-desk.local> <axgodAGroPsmHVpK@chrisdown.name>
 <axgt7TJnJyaQZnia@ashevche-desk.local>
Message-ID: <axhu0ddLI5b_Xtn3@chrisdown.name>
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

Andy Shevchenko writes:
>I refer to this case 00ee22c28915 ("PM / wakeup: Use seq_open() to show wakeup
>stats"). Yes, I see that here we use procfs and it has some differences, but
>the question still stands: Are we sure the same condition may not happen here?

Aha, so your concern is that with seq_read_iter() allocation under
fragmentation could be very slow right?

If so yes, it does look like that is possible. Ok then, in v2 I will keep
the seq_operations so a read only ever needs one page. Although we should
avoid how they did it there, since that brings back the same problem :-)

I guess I will have c_start() find its place again from the last console it
showed rather than counting entries from the head of the list.

Thanks!

Chris
