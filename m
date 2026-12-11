Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960184;
	b=q1K2q6rtPYo95p51w8/HNdSFW1rD0h414Y+VLweOTe8urtv+eLw1kx2++VmPDTarqweF
	 /kVLLDEOxQ94vd1+knwe3qk0iStj0yoFqWMU9d2fJ2xthd2wTl/foDBltqjS7fGv2nH3w
	 S60vamhHylyGi68eGA4tXqphr1eVJhR1oNgp8+HI66wtc5J/wXWJ6gDykqN8lYePvmeyU
	 L17/CCmrPkE6n6g3BTcLgl0yNsL2wHKTQ1n68bFIPxkNPpm5YjThVKAsGY47CE14NaCCo
	 kgWNGzUfgKkxghmXHhjFJxxspfltnwjX2FwICxXvPqLW6Aea7vNbTX5hls4pJjLqieQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Q6GO73SdmhlTwvcQPUUJWHSdXSIYlUGULhze9aWsdYs=;
	b=i2UmjdAhannCaqtjG/PEbdmtsvxk5kqa4NsPZunhMcCLX+HG710VpKBl7nDXSXxktyn7
	 We2yaaDqfvc9kPYDUvLKFcXCeFl9vfpI23gwlyVVUoN/BktsktrXDLjp2qaWAlRf9wRSa
	 I64aiIp2Hib4+ybjElwkL6VxkvADWKcAxcKqbttdr7OifOZGc8sXafRA0CsTxr+19kHUQ
	 kRfkkK4CtpxK+D/i9EDrJzOIfRwl7EVmr/j4OXH9FxqpZhT5MeiRnU4S7sV38rGCPu788
	 4kAYO3AmZGcRO5eyk5hhe6chiySpQdRCXhTI2zrbx7fXZAbLp8FvggUAsSjOiTN8pag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UjTlF+Q3;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5505C606A31A
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5505C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UjTlF+Q3
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso479241d50.2
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960183; x=1797564983; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6GO73SdmhlTwvcQPUUJWHSdXSIYlUGULhze9aWsdYs=;
        b=UjTlF+Q3SKaW5GLA+7ow6Q3FWwg5xvvtB6HcBlw+r1Uh403mmh93fjDxuQAAlVxsDe
         saSAhFARZfdtuygbMGOya4jlnYIBE+y0sFlO3+ua3nVblIYioy32QFjXk+dTdjCle12c
         HryAIc8thrU9xOPxN3H9yijj41CD50v8JRELE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960183; x=1797564983;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6GO73SdmhlTwvcQPUUJWHSdXSIYlUGULhze9aWsdYs=;
        b=FAR2sRzVoGObqqesqurs0t34k1L81CHUxjOJFX5KwuiaYfeslSxj9RV+7ZogzqtQAR
         Zep/kF+p0j6ahL0W1xQvXLnmX3GE0y/vRYsxUuRk1HakAri8xoaG1XDaxvQdhdtZRLb8
         1Xnr8YE08Kx3WUZQ0JS5RbW1p0Wf7DQBtdST6Txb7x0gfLeMvNEHbwCNKtbREA7KqIOb
         6paANshfEPR6uJrKlS9JZGY70UxkPs2TLUxrzhD2wiGq/wc7suoxcJGyzoXgDDkatLEn
         8CJhdel9ou2nnTD5/Sd55PU6l0l/lDq9kVItUPpsop+T1/hNO2kVorPX7CgBSm7Go6S4
         rp1g==
X-Forwarded-Encrypted: i=1; AL+hErGI7MrJm8fX2XJKcG+g/bcEosf3b6BF2He1THgawLu1i3iC/UaiFiZZPyvi3Hi2TnNwzxt54QY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8hc/jlxZ0EK8EmrcJkgKFsgwkex+taPakZ2qDTK36yG4FM058a
	27yJnc9ZSzSVzM8k0+DYi9WKvT8YqvyuXpIdUOGCF5truvh+mxqs6lnj97WOi1ga27I=
X-Gm-Gg: AZFdTZeOn2NXu2jcjnhJ/YeHa9SxkzMiR7gj+uW4Io1UBFMSnPNH4OSfphexgH8Qsvw
	UgezwE/g6JPRVhuVDf0WoN5LmQC9x0UPqkRfZX2x3YtLgTt++04HbTH5c7LGl9pHc1L7VIxol5W
	fUlOYPbE8RMDj16GsnwxHZmwtGr8xLRAA+BuACUoyrEYrmZ7se138SN5g2fEMuwRHycfFBGatAe
	3hBExV8T0slPbA7LaJTAfhTlX/3yst8cm5950Uxn5lxpFK044ShmM3CdxpzsDirSZPZww/iRVKL
	xT2zRphfjJ/dzFqrdkpJAPUpa/87mmkkTZIkW1N65aNmsy8e1tM2mQmKqbRunt3LKOy2OdRNKOV
	lHPFxAsJLPs6Kno2Zc+5lJCuhEyHsNBZKLeL4uCBT5wLMjh5gd28hC+gESIKP30Fko17xUDDbuV
	Hd6eHl2YqqpVu1ndJwMsV8jFkuhHzCbmNT5kNRpHa1pOgKvscrn1olCJ2oj4QcDZoWlAAa2vStC
	q+wQRs3z1RGbX1r280yI4wGDlDWQRtAnAEfvMGsYFN/YRifREqvKmue9gQA8Gk45DNZH9f2d/rl
	8FktPjhLv0OV7zU/4bo9BManhF/Yn25tf8w/u+GfQB6bNifbKAEuYNtFTNtMfnUBDhN+AvfXAj7
	urMo2n9TiyauNkonX+q7WrgFTHtoRYVw6RGGVtMAwn1ihzVuLFxNfxCXjy7yXj0wzET3zMeaK3U
	OGPJKZgkxd7K4Cgko1+oEq4NrOMuuffgKh7jCRc70KKxhjr5ZJlQk4Mq0g+Cxq4LxYOyXgw9WhP
	1Smm1vspdZbnalomcQ8YrFrq0ib2zgxkjGUs7Pt
X-Received: by 2002:a05:690e:408f:b0:67d:b870:a324 with SMTP id 956f58d0204a3-6804fe95dafmr922925d50.7.1796960183085;
        Thu, 10 Dec 2026 19:36:23 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b9ae0bsm635033d50.23.2026.12.10.19.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:22 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:20 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 John Ogness <john.ogness@linutronix.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
 Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 10/18] printk: Don't filter sysrq output below the
 global loglevel
In-Reply-To: <sashiko-outbox-253289@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253289@kernel.org>
Message-ID: <axtvtO-0BtVRlwSM@chrisdown.name>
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

sashiko-bot@kernel.org writes:
>Do deferred sysrq workqueue handlers miss LOG_IGNORE_PER_CON tagging?

Yes. Only records stored while the handler runs are tagged, so workqueue
handler ones are filtered like any other message.

In v10 I'll tag sysrq's own work items as well.

>Should printk_delay() and suppress_message_printing_everywhere() also
>account for is_printk_ignore_con_level()?

Yes, I'll apply the same floor there in v10.
