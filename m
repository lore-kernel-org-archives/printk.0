Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866164;
	b=yBwE0jJ0itD3TYzlmUqps1X7G2P+5zaZryyX9qpCdpzqvGdjfD9uztlnBA3UvEODMY7C
	 ubDi97YlaT4UToHIwycgvOJVnr1DSrN84TjhzYI0TVvcrDbQGLpoivT8OAEquYo2u5jXG
	 CVX8eVbVwqXEs/QpX7N22gLnsXVCpc2LqXnJmSialN3T2M0sqNbNRmGai4U/n/NcWxkBK
	 HeJ1kzTOFHO96FCy3UKthI4ieVGGXQtZ2B4gpH5+pqnDB+gE26K2D5zREJXT9S9liCaQU
	 uUopjwVKJK3GEITkpyLlKuKkzKLNWM1PGyC/LGr7CcIBCJO46VYawEE2sDJZNhReWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=4OzXBE1sajNKlpubf2mBrokrBURoQHbZa6un5YO6V94=;
	b=DuocT/Gf6CEGEmT0Q5iElo36DtBTncqUdgtoC2tHQTjAjMy/4zyfCNtviva61o4uHcie
	 Yo2DpkwWet5m78di9DN/EtfKw7VnoLmzVtMuFscLGzh9yaQIilTyv6cPmg01JBIBzojon
	 WDCLnagyHhrC/B/T9jGQktsvc6sSYi4EXRjx875gBkuDCU/farMSOgHedFFk/OtPwirHo
	 +GWj+Ajg/JOceW1fDD9P+SnENyW+mrjN8HF0H87ggJ83N5MkwC7q8yai6uovvalGz9UNw
	 EChYwy8SwVs+nTy/1QM9MmmHNzIIASPcTepYKfBkGR2b09x4qAB0qRlSs0161cXt4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I8CGqIlE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788E0606A334
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I8CGqIlE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso2754235e9.0
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866163; x=1798470963; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4OzXBE1sajNKlpubf2mBrokrBURoQHbZa6un5YO6V94=;
        b=I8CGqIlETmR4uf59czcRidyIJJnmk0aQDlOQqZCuuckvbTYdz+PKpp8vDB534On6/7
         dqEn5srIOGf1uvHgyXT7JivTUI8yOopFUMhFrp95aXSX2VjL6QwugFOd0XM9Ihc3jpnK
         RZbTU4HmA48h95GtIr3OdJuBKtti7VoTBkQFs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866163; x=1798470963;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OzXBE1sajNKlpubf2mBrokrBURoQHbZa6un5YO6V94=;
        b=IShgzc/7UBO5MwJoXki0GKAaqP6nzUZFzo/yUOq3u/aslJxZZwD+b526IbuwhA4Xul
         rE5WCY0EYezcYrbkQ17NgCNJGaNa7NMiXs06Ls6RxIsdYaqD+iMX2kxJTOw9gq2+230e
         aAYVW0xi2wuGM4SoVe7QsZQfCn3DeSdjeK/LNCO/JCeMjlwzNeMgK5tyuHMQw9tXkCGE
         N+L2NY5N9T+PH4gbDmEABZRAc1nvFjfFIaEAsZfxPnXptAb/VaWF/0I3XSH3RAJ9ThIE
         4huuKh2EzlNczEMrHg+vW0d0G0NAG/DKpi8E+q6tsS1hCCqNvLFVUxwJVWJqUAtr66Cs
         g2cQ==
X-Forwarded-Encrypted: i=1; AL+hErEq/y69mwNfMyKGKZnDpXFgvqDdIZqwcBzGxjbNU1IwLHXR88dS6krhY2tafK8i3paToAr8gYY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGd9eFApKAtEqwUPlCURdMunz8HZeHZqWJWhUx6Z1NAnJaBcXcK
	tbRzD7SN3fKrGRU3JF7x8ajNmBBikivK9uwGFqyfZapOaPnzjX59MW2ttfjTR5SFg6A=
X-Gm-Gg: AZFdTZdCEJ7EiHzugkAXTFMKqKhYUyM4Ca2+rfFCqQktMgUWBset/ElMEtm48SFlEE4
	cOWXS6jb37QWVm1qjn8QcoOxGxsjkkmdgOd9NSWLZ+W9RTW3PgaodRmz0Jp8RzxGHadLELXmbXt
	z6FEmKtgQ5jYrkEU8GxlAk7MMYrfYduSDzLcIFogjUkvJMGQFzfmTjQVBSSSHRBpiBMgchHQtKw
	I6qdAZHJnTEQt39TQv6bTTBiFgDfB24wunnX0DW0dHXAovreAppAMtVQzWQ7R1ERwBfYVhVQHOu
	9RSrxFPl2kp7DzRXZbg+nk/G0RyaJ2Zy/PaewWFacfVGsmQWfr0wo6/bq/wH/6WZC6Rnu+ygMQj
	jxwoTWA2CpQaOUxyDJWCQjfU3Uba3xzbwswkHdgL5YgX20W6T0DyHMDE7OUCd9I2tDHX70nHd3F
	mrq8hwNv3reyMqlS+Bxtb9o8MZjEE0CIYkv0fbUUA7xAJEpchwW3RvAS8YXtqu6M4HfB3UOUyMV
	tN2cIAz6AA0o5hvgXhJ1Cuy2HoZiVRBryUi9MZ32vorqefM3ZCD+qdU/bki/xb7oc8QekKs4YV4
	q/NIhSwDwCdcoZAc0j1tNqQCBf6THKWudGswUoS0PlRByoVGSgBb4TafU3TFKROeY6XsHm39DKj
	BoPP+KNuMNyfTYMWTMSWxI7QaRDs4dr1wKFevffVnu3rf60HncrKGTQyQX7bPkVP+JZWsr0HBSw
	/UywkLy1Q32k3TJKl0w5flSKYLeJ7R05U0+X1LzEuqul5krS3qg8On0ySDYCGs7mdvvoCagXOdE
	Gxo2TPOdw==
X-Received: by 2002:a05:600c:b85:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcce21780mr6955775e9.2.1797866162852;
        Mon, 21 Dec 2026 07:16:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm262084345e9.2.2026.12.21.07.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:01 -0800 (PST)
Date: Mon, 21 Dec 2026 15:15:59 +0000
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
Subject: Re: [PATCH v9 03/18] printk: Prioritise user-specified configuration
 over platform defaults
Message-ID: <aylCr4rfgJAhAae2@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253285@kernel.org>
 <axtvqwtVUCr2bBxf@chrisdown.name>
 <axwXWV7-9o0Jxhge@pathway>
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
In-Reply-To: <axwXWV7-9o0Jxhge@pathway>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>I am a bit confused. What do you mean with "leave this as it is"? ;-)
>Do you want to remove this patch?
>Or do you want to keep this patch as is?

Sorry, that wasn't clear at all :-) I meant keeping this patch as is,
without a special case for the braille entry.

>Anyway, there is a risk that this change might break some particular setup
>when the options on the command line are wrong. But the new behavior
>makes sense. And we should try this change in linux-next and some -rc phase, ...

Makes sense, thanks.

Chris
