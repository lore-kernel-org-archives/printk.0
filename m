Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866177;
	b=dX8ZWQfXguTvfU+oT6IC5dkZktjVoVylTddGZap40/oDWfUuAsDLPnBz+D1EbXaJ2sAv
	 1RYr2pD9GXlqT/55usGivNToo+ihk7mSfe7hAzs9YQmp1ZHG4VJtI3bXPVOAXJVxiy9Em
	 zbA5AMuBagtHbdO+xEU6rzthMA2skufGfOVHF+b2jcfdxIeik/t3gwlPECYBzLQLPIFyt
	 iMl04qdkUIm9+3yXW4qLvfNKmAIkk4zYr20yxE75wMqZXtqfW3dYGFew0NcS0+/6lz0tC
	 60LKTANLrNWzmRoiJD9TgRBDX2XuUMRt+5yCmILL1x3WvW3RvbPph1RS2YefPviWgEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=2nwMPBaCPT8HK09po5tZWY/CeMgoANenPHQ2incnVys=;
	b=ZFNi7aRdjOXcl4RiriBlaAi8+hLf9W+rt/4PNNRvAEpsn63EDwHnugRXEwrpVk7/gQ6v
	 BZlw2gDv0cNRGRGrbCsqkP5sn/1jX5SMPpIrJtBbx4EkHenTXj5Uar/qLcam4YB7Ju6sD
	 p/8++/d5C3RK5UkM9p1yvN/O0J2dhehFlFZXZIqI33ppkip4A6Dk6Cemgno3FFjQydEGT
	 +5CFDO4me9pU/Jee/hihgwVlcUoZwMC/kFkub0L5OehjiMD+KloKK/9U8DaJ2yBkzan6Z
	 6ekDI/efAb3KEhhuF5nff9jgIKdL0JuKLdyYyFHFqCKxpzP+PDMefgJmN1Iu/WeZSEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jE6PcU87;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4002606A31A
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4002606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jE6PcU87
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so10712985e9.1
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866175; x=1798470975; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2nwMPBaCPT8HK09po5tZWY/CeMgoANenPHQ2incnVys=;
        b=jE6PcU870t1N4M5zlMGlcLhBFtxW5bdMkkhFZ49udrhBYflOYDBSNM89GdyHsX8u6Z
         /+NZTbRZePsSzVvUUMDdfa8WEaSXcFQpbPofB877PhfjTIvdpvwCTLPqQkGXhD6DDB9i
         GgAtXCAMbTgBKYIDj/dr0M3IrEfg4TxWaGhzo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866175; x=1798470975;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nwMPBaCPT8HK09po5tZWY/CeMgoANenPHQ2incnVys=;
        b=O+LzL8/Psret0vIFTobec9BP5hiq61NTe6h6dqqjSqskpa1ENn0NAeSHXeLMtf7Ndh
         xTOr6QVP08D64vl2qP/YPXugC4CVsCULiaE900R9bTYcXMlHXo5TlGxnuKXHlzv/rmC0
         0YZjqgO7N7CR6kUdCSmLDw2eSVxw4V9vtd53ZO+dt6VFSkT1LX6DKPTkQJIBS7aJ4RoV
         RsbBye48eGLuISamDvsw1DRdw02gP9Px6TH7EFrJ6rOa8xPWCJcLX+HyPlgZIk5mX3IG
         d1sHJxIh8YufORpzcIG4/xrnqZ2SJ0ov4ALddFG4Khz5V16Jfv+F+scYicdFcrGa/fhZ
         rdgg==
X-Forwarded-Encrypted: i=1; AL+hErEFufE9rviK/vUuYPrc21XHBdNeNjljX/IAlGv2LNtOjaO4D6aDZdyWpxecJyIu2Auv7bOtHJc=@lists.linux.dev
X-Gm-Message-State: AB4q+uG2UEPOFCEKW3kDB4Mty2+0j/yNAN4VYhnxWk+Z8N2m9+PwUOdj
	37aIn/+6Kw3UqF1M8QRxWyGEI5tE+YSBp0vq362P21EMWgV8STEgkO9AGVonW/7ZnLM=
X-Gm-Gg: AZFdTZcHBL3QXLjX4EOMNqNPMbnoPxhPOTo6su+/ndSkcQgcjiAjA+RG8alSaQarvjc
	KGNFl9nhHZVahTefxn1qNPJhRFKlK1SSZVdeke+MlqiOITkM38NbXV5uY56iMLX11gcIXPF5l9E
	rIx1Ia5zf/EWwWB7IUMyVR78cSX6S///4SkmMYf2493kviYMsZ0gsFSP/TrvsLGsS7Dp/OjLfmm
	P9yoMpEHSWUN8lK2naWcw3tI6i2n0YuFik9AZ40xsJoHDMoj8sclbl/u7ZMLBbHltJ3rzVSoYo2
	6aZW8ggJHa9wKEM/Ky7y0BiNKcOKcdeeIVEl6Q8cScMCc0lwnf6AoyELkVsdiRrm9rZnghr7pnY
	xXkvLKiMNL3eF2qhkUt5fjSAjN3WSLTS3MnMp106kl42GenmdSkntZYhCJ0LThWCTfnKPlmMY/b
	dvd2TKfnsCFt6MWMiEj1Rz8LiJf1nEBX6DSnISYOEcOR3GuOX73PNkdn/fUZ+bjNJ/BtEzQX6sM
	QitaO+2+v+uZLWCQkwTAgnMYwaNIyR9lmKid+cTKJyche53IhW9Chz1DKkxz5OU15oV2pIg1e6S
	/Yj9BdVHRWVgT1j5nGihvIQvDaCq2+jiuhrVaigqTU1KwmjWDV2yn0SBZVztn7Tcf7DomIUvIwN
	W6k39DPX29vDQJqZ5FcDMhzuSSRHgtsfZHBbtAd5cd6avBTUwTf72LVLpwAjUf3ldAjqpj/tswY
	LZgdhawAsh/B9tACnpaoQWu9ZCjSyKLzRYQa/RqAcwGR1rfZr9mhqstNOo3UCzkoIXHBtQTXKXq
	U9gcxDpVg==
X-Received: by 2002:a05:600c:4410:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdca5573e5mr20258025e9.25.1797866175400;
        Mon, 21 Dec 2026 07:16:15 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm10564645e9.0.2026.12.21.07.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:13 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:10 +0000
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
Subject: Re: [PATCH v9 05/18] printk: console: Add per-console loglevel
 support to struct console
Message-ID: <aylCum0w09CmZKyO@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <3ad60534ef1d4c0db419ea68fb4ce07a7cbcce74.1796617059.git.chris@chrisdown.name>
 <ax_z4kRkbNJ86_ta@pathway.suse.cz>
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
In-Reply-To: <ax_z4kRkbNJ86_ta@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>     I would personally just remove this hunk from this patch.
>     These two lines are later removed anyway.

Yep, will drop it in v10.

Thanks!

Chris
