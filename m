Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897423;
	b=RIfcx16hUHlsdx8pryqE4EbiFZWQdg+8iRnSQMa+vBp4YJaR2RUk7F4SHmfYsz5YUCXW
	 4sC8fCXf9vpHeiqniwlX02DWlLNtI1pbIOX9Fd5pg79Rb8SAsBo+Fs8ZNXm5bI/XMzEuv
	 rzNkGqCXzO17EiZ/jxktL3h9VU7AbmlZn2V3bMRBemVjmUEmZQTtJWn+DYnD8Sjg/iaRD
	 7YqY6MiP0DGXY6IMrQYrGp8bqrmudUTDsq0GxAmt2nWGFDPpEIlQ7Lyj8wzKxbkeyZppE
	 rgCcuJ98t61EXTebU9fwB39BIcVmpqsnC9v2gB+VFmdZ+/VkGs0morchgQjfABjcaYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
	b=XIoyzDQhCixdZ8i7YqzC/CaINmAUXoFIHa5MQrVypw/3FpeX/s9FKyvJifvJQ6UI9Vg4
	 dQpGufPzkTczT9C9dzj/Lp9TmLMYxM4u4PA86wmoAPb+xxzymiLjwNkYCbewoClW3wA4n
	 bijK0arASjiB5KzxE/ujfxNIB2EDTrbOlpsO7AHNRU/tYLY4Ayc/oRxfXcUvG0EAk0ars
	 7jS56KllFeR1idiHwlFIgzZ0xuTduUu7ZelborF2UMlCToeu4H1SXPYzEqvdM9Pjt13L6
	 ftSGaTIv3BYp8ntZOUaL80Kcf4cAxN+Y7aq4+sgTudobB9+tEQwx3H29Lkx7LeimzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="cRaMH/d9";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46AF2606A339
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 10:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46AF2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cRaMH/d9
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so6971715e9.1
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 02:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796897419; x=1797502219; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
        b=cRaMH/d9+/prRcBCQsGIXT4iuNjqsg77cZvxl8Gp83I6wlP2AHPfM5ED3SfocMBQmK
         btna1Plq7p0dAZ24H4b9rrXzziu7px18ZZgZMwb9CkwtoYVl8le+W1OeUliEx6BK3pi2
         w6cTE41CM+2tBiqauJEGsMc8LCa/4k81gX9I4f1QMWe1mqc0yZz9SW+cKm28G9poTbTd
         uyohh3LLZfHo8WYIuEW41n3gCUpHb+FfBP+aNf5BN8W3wjkQEikT1wc9ESQ7Ffo3NKsd
         PdJBy/qQ55VPMQ43XpJzMALwsTi8+83dWiehydWJ24m9Ihuy3GvPKhkypegZanHaYH7T
         KPTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897419; x=1797502219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTYM7a3atQtYl0hSXPLLSDl2eLjGAiLb6xNrzGfQSj8=;
        b=ZwjJ2XZbEIcHDpxsqfN5B6oJ0MeLldVrtuMmM7wDVjbrBj0cKo7hYVkR1Ie43mdjBT
         5HJdfqT6W7FJ/wH5N+7fPX2THydhhkCK4Csd7Wq5OcZ1QxUn34SilT8qrhvz91pqPZ5h
         7tv5rdMhImuS4rFZcO7qWARIHmfRmsq6nXfw/OvUEY/T3JLQp5VYoFjEl5BfQ1Q5zh+7
         IPP3KW/1pLx5VPpw67412lsfXcELTemdZdZsYhwCpQ0zaDhOkdMLp4xcZvLA/vr9ix4o
         VwU2rgtv4E0ZRE2tp2C6AzMxSzXvtZjvPWtDAuCivTABtFVhw+hWpCeWEjO32zFPceEt
         NhUQ==
X-Forwarded-Encrypted: i=1; AL+hErE+JfchKAg3C4xH4FDqJrwS5uJjaT5mzRNzTElvjTfkk6/DK4vuYIQKXH69Juz4t0NfIFp1LKY=@lists.linux.dev
X-Gm-Message-State: APuU4Z++ugiLgRZjPS6eR1wEF9pGsfjyiGbSUIwRrs4tjHUGIxASvDyN
	gukbnvtAnUhK2T6ouWwbsFVir9hNaWpRJrMztWuVmUnJCbWJOi+UahlQRpv++HWUq/M=
X-Gm-Gg: AZFdTZfBLPmBjiiep7LiTcLSGmbjcBJ7N3uRwAkQ67u4e2fGbQQnUgL8nXuGB6YN3OE
	JGLc4yavR2mFIjsvlwAzOYTZg9ynxSOK/q0ilc12Yv6511AiBOMemngQ5Bdtyrfy9Taz7ExBRRg
	St2gmdCmTbCyp9A2e6YAiNlENW+qKonwEXpxxIpZmAiKqZDSxIvN1hQ3a0eWrjkVUit49xI9yqy
	W9rxsvtyGkULNIbmKVhpZCHN51jn3G7KBa6eLE/0JNvWK01QTl5LEKJMhz9V318il9MAP/Vgoq5
	FcmsVJS5WT1HPQPzr6Ykj1qbwls1cb9fqW/g+89qJjawfuWuESNv4M2d6t01wl9nqCKXc+LXFZN
	ttfROD72qZEslk5VxmAGn6DAyQCGb6XXhLphvdTmnG74Wb9V5BYIeNH2sNVI2cQavgxu9Pbaqyx
	icl7Ngc0UH8tB73z9F6qaAjeGKhLIQqgl+VOnef9ndn+n/phImGzRvZoT7Gb8KnxRha0brWAPpU
	BfegrRVNCcRAU73GvbMDM/SZJAw59lUHwZJIvKsffByoq8b1wzEceGLx67+lEm8Sni6BAbFW11g
	g5hkmw9SlDSiFSMnmbRS
X-Received: by 2002:a05:600c:6216:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bc237bf432mr7688825e9.11.1796897418665;
        Thu, 10 Dec 2026 02:10:18 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm52997575e9.4.2026.12.10.02.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:10:18 -0800 (PST)
Date: Thu, 10 Dec 2026 11:10:16 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axp6iFnyFgADDT9J@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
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
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>

On Wed 2026-12-09 16:26:48, Chris Down wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Looks good to me:

Reviewed-by: Petr Mladek <pmladek@suse.com>

Best Regards,
Petr
