Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363874;
	b=qvZypKvLvQ0p/q8xyVpH6YFdapLqGK6D1Pfv18fpzLppfoexStNu2OQkyWV9P7bDY3kH
	 PBYcGOBNVOJgjRG3k1AioidE1QtWDG8TVWuUFC/NIxU7SJ9K9Q7J7bSoiHxxXRTarW4UR
	 xWjR/Yo6MF61ROSUAUO3g5QloKIY760GTr/ETsZqA2Qyyq21xqI043/lVcZZy1ditqJG8
	 i03YVl6V4XPQhZ5YaRnk8tu+t31Bi1PkMsQya1yGWEIe2R8mSeYbBGtuwTR/1Zm7DGD4c
	 U3J05LqY6oGJOU/pd1K1Kk0QFiJCgUzzws+mc0zTQVXcbs2VSj21lh6ypttpa7HwuIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
	b=GagimJg5v6yCxtCHUUpCiEnj3wEZa0Sy7X0nboRkBllrq25mIvcLG+GspATEABzYLTnw
	 3cvtRFJFGp3Pd7Ya9C1x1rNrQdxUwXRzbrj/qUNlZFlc+pVBuCnZ5MUwoMqP6YYFaM2ds
	 GjdQ30nu8xkA5OCzeOHuREmedSQ5Qndv0xKh/78xKccurMgiEVXSqH6liQcUwior6KOwB
	 WW6rIQyL03GuLXwE8lRkF+HsWduYsEdvoVZ9q+z+GT26vApo3AXtqLCBqWObKW/TNfqHy
	 VRWv/uFXwIaaKk8WSccoVu6sQKb8gfDaRrZ8hrrWIr1eg/TSQHsID4IKo99L65KgxEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xIxsBk08;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86947606A6B6
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 19:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86947606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xIxsBk08
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so718358f8f.1
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 11:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363873; x=1797968673; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
        b=xIxsBk08AO8MvX8tAsC9GGI2FMdGR8wRwnG8u5o01Slv1RKPQQAHxP5zi0kQo6Ksqh
         yvs9dOv+EUIfEU5TDmYLzUcPFXtNqhe5mT9TVrLfS5S65vrTqv09zb4g6flmoQn009j5
         AcELUu2vT8Ss5i/ei4Ra9d5Qus/+oARmRgZUc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363873; x=1797968673;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w3hDUfvUuZcYVYq6SsE3OuyqMg5PYM1yfBnke2oQj0k=;
        b=d+fqrnRjYYYpr+2nrWx6tbtQQTAQfpSM2yByg8V25Ng2roj1gBZglepaBVBkktDpEv
         LvEW3xkWq9V4oC2zwDw/Y7TPOkRRKgrn4ZGIQVK7jk2U89n8bdMQBTAcaUjIOuFQaHsh
         dAhoSbyGK0V5HEb0SpMxA+ojsD2AwmiB8hFDNLtjuytPHMARh3IZWvB8c3SqDzqgRTbf
         47CFS2eb1Cjs3ZWFmTCT35IrWjDngc5GDJEQq5TejHysXtmzWQRtdHcnmXUnIcTU0cYx
         aoDWQIRPNsJB2jcSRyljVB3P98x6XwQB714zCgkic5mkYaPAwOEHoFTz3Gy0TTA1nB3c
         bkZg==
X-Forwarded-Encrypted: i=1; AL+hErFjF1A9as6SJ4tcnNqkvxQrBKoIumr8u0ApcmVIDkwWWlOyar41qiby9KSBvMDN4ohl8yiV/Ig=@lists.linux.dev
X-Gm-Message-State: AB4q+uGW7ErE9MViW82We5QHrZm1FVwapch2yg+70pZsa4ygfYGZgK+d
	nzKUfmm3HJiDRUjDd9HMo7dXNzWJW8FpOcSRrfgWsWw2Fp1jSXOC2KOKUOYLnOIWtPs=
X-Gm-Gg: AZFdTZep2tEEITWEaeuGZvqu8E7f9JnJqXoOZobSP2f/OuBhvTrOcSj3Zpv0YmrfC5P
	MK9EM146kNsXoe5Zqa7DEx5M1cCXZ8eswgtWfa+jPzBWkBa4/bvBD6MC/cruOcAIqWyQLDfUY2U
	ddie60rzcTR59WNySpqrq+K6IpgcJOLE9AZa9Q0Fk81wt+YB94XFRIwRRAVSK/A17m/iZvCVhir
	YSq06DyhN3Guu8un/TI1lFeUaP31dH/wQ1CSRRoZkLRPpMxevCjqNjPdGoqS9udPU04FSk1zK1Y
	u5JU+RxSYAlgALQ5eZ4TvNr+2Jx8Q2Nop3Lh9+g6DZS/l3l+Wzcn2sglYqNitkxEzQnnt8S+WO5
	kU/cA1GAB8l0PsZtOAIpxMoW0xLovS08/3oTiN3y/SI6KFX4L3a2PMYYnu18AbFpQdWyhRsCUM/
	BlPBR6EzqK3qt7kz95TPDY4VhPNFtYI5bBKvaCwhBjhNLiHA4KnZg+VWM6sizYhKRs6Mqm6Utl7
	RKWuN4SwSREWlDnY1uDflKvMrNjrFf3305PmqzhmEoKkL7kA8XNBCqjzJSm1sfSTLIF4SbYs++g
	UhUjUD1Y8uTfsqt6aAkxSlT2WZeDOkOVpkFYQYhg6/MH16ZotMARoVHiCiIFl8Elb8tF40a+6IL
	WTtupfONiKVCJ1ib+DeeKBO0clmCFK1VZTNrGue1I1PvrlhBi6fnrIC4r0QU6v7yBzwu2n/vp9C
	/MksQ3vO9IHZNXHMq8GV1fFUQrP0FsBWx+0nRve/W7Uj9zcCNk6j99EcibS3nNEmhRRAyBcl5ie
	oPKDENKk7UnEUwGhAVjiVG5es/rkfuzfrTRzDEpprUW
X-Received: by 2002:a05:6000:2b89:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4ea5b993aa8mr316696f8f.17.1797363872810;
        Tue, 15 Dec 2026 11:44:32 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f261fsm483289f8f.46.2026.12.15.11.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:32 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:30 +0000
From: Chris Down <chris@chrisdown.name>
To: Gustavo Luiz Duarte <gustavold@gmail.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com,
 Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
In-Reply-To: <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
References: <cover.1796594604.git.chris@chrisdown.name>
 <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
Message-ID: <ayGYnjYLZGGnCPAK@chrisdown.name>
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

Hi Gustavo,

Gustavo Luiz Duarte writes:
>What if console names were a fixed prefix plus an ID instead? A single
>IDA shared by all netconsole targets, configfs and cmdline alike, would
>give us netcons_0, netcons_1, and so on. They would be unique by
>construction, with no need to walk the target lists or take extra locks
>when a target is created.

[...]

>The target name would then stay a configfs concept and not leak into
>the console and printk side. If users need to map a target to its
>console, we could expose the ID, or the full console name, as a
>read-only attribute in the target directory.

This sounds great, thanks, I'll do that now in v3.

Thanks!

Chris
