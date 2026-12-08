Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745335;
	b=yVrVY1shdd6I8Fqa5+rmQMXJ2saLzmqmPBDHBQmoWl84TnNuapqXBVUPyTefmIfuYYVa
	 JfFJo9npVNQawD+Q3/EQfxkEfLZQPtTe05RXX1NTDN62zRWKUieGwU8Xm1EzwyAOOiykk
	 HlJrr2721qjtjiJki7IuLs75hNnzMKvVG0mhGbe19IKN7VOR9SA4D9w5+Y2JegEyjq9cS
	 eWeDp6yrTpkoqEIXH+VhVPtIeQhAXDjA6wm511HcbmC7yYS5ED06XpxtHieB7cUnBPfyK
	 JvX2qA7zuMBKMJPs6elLO4yX2bKE9MmnvU7SzXH1GlaaB+qloItGdN1cbPsd5HKRsYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
	b=p7zCX0CmYNa558MHn2myBkGnGKaet3LQrwlt9bagPZDnvnbxsVi7Zrakzl3cl9eTZ7/T
	 /ohZKid4YoHI4WcJKcSyWkbHSTCApAeNke3jP3PPnmHwgVQDV6DZMsHQhuxj2MyPVA4x2
	 uTUZ+VH/7u+cjxd3q8xzDL/Zff/tFcWdiLarkrVGeWh/4ua665CdpMNSn2Za91EDKQ+5y
	 gisqeArwikwNec6F8wbb+zu0BgPrHPK/grHjomuG9IcwDD+uEddHs2nNZblhajbzXStNj
	 45myOzcLNR3510EVMHQ3KX6G2pdD2MoV8w8+cXSUSuSF6SQD+mH7zsHwxyvTKtFGPlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WKItLHrF;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65054606A6B3
	for <printk@lists.linux.dev>; Tue,  8 Dec 2026 15:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65054606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WKItLHrF
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d07494b0so10958537b3.0
        for <printk@lists.linux.dev>; Tue, 08 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796745334; x=1797350134; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
        b=WKItLHrF2Ko13bVPJTKBnhbJs45QsAXXwkest3OAKtauUHsCEjebvV5GKtWr66cKWk
         Irt+bDlBJzZSi0XDBFTeSbQGxsQJWwCT4p9AURVGfzKDLMh5oWNmuQElR1yygfWTHUQf
         66tPUbJuVxGrRRdzYVQVO8rmrn6UkC46FIbYc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745334; x=1797350134;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSV+xKz+QHs4RWd7FDdrFUxSo0Vd86amxjI+7yLr9vc=;
        b=SkgDUsFmYAQHu4oZ3gmqCFPlCGYvEXJCy6JzOlVXVwZvbhlXMSkUbZ9TSQidgmG/M+
         +pFRZFzlj4ZqL0HYZzws3mDBTPmFqyzaviRUGdHUPdrkgvBsmROPFE4IEJzkL93PsaNk
         XvSDjhNHNONVol+llU2aMaEzM0NjI/9bJwJAmfcNQvR4hQNBWhI2ZHsZePN/WopFoO36
         A+1uj4Jw1o72KNOcxv6jmSq89NOosgKzy4SFAP1PqFwwU/7WTm9xU0eMU4VDVRQ2A/Qn
         F10vjlfR+J0xAtldgQG+xTpG0C4MMJiGnBTW8s8BweH8FfccSsTnfFMzwranTvb1xayH
         CcIQ==
X-Forwarded-Encrypted: i=1; AL+hErGwouDlXqPQUDMymmi4tX8vHzAUyLz9NjeignuOQ5nwLReh98p9YJ20qsfvFXLq587zzYybe8M=@lists.linux.dev
X-Gm-Message-State: AB4q+uHH3HWnm/un38M1SVJK02EBaCgqZ/jJ3zKEQ0URMBB1oSBwjcyq
	rI6+rsOrEn8zILgAq+Ygr1EzOZBoMHz/Z3L/pnLcNPh3bB/6hukbHK1iV3oroSNycJw=
X-Gm-Gg: AZFdTZfLzS6gs44PB37pCnWCBUH1Kelku6VRmFQHYOas/V4oFjtNdHBbRIuVK7d6yHq
	WMv2FXkSRf8fHcNW2Ns768XRcH6Z28fpTRYc6KqxVgRu/LA9syXpRyAfo2dUqNanjy7ODln2uml
	LBA4akrJCOFvkDWVG8n8FmK+FWUWpoFTLyrBqW262T16lchojYhmuP5E91ftkHBm1qbDSDh47A/
	iU2e3CooQ+iPeJRsFsuEbgNhMRtXSJHBArEOTxVvFZy+87f+cc+za9DImU944rx7ysS2AkwSEyb
	J/FiUakwIi1kCSybsFbhoufy0PFtfsU/8dhDpA/fkJHrRkzLAMVanQrP6TA0Cu1dYndpHr9KPSg
	d1DOsj3Vs8h9h4+uw7iKvP7wFLN0OPKQKuiv2xaqQs+2zvBIibjvd/CagIw5qYd2vq/Eu6x5DTb
	/qgXXELf0LPn2IZtx2UEQhtMDoVfjJwHl81faD/alcwqmqybIfcdlwAPU9zLubIP0ft2lCUw2EI
	mR7Q/ZfCZ2HZPVUwQZrK85UwbubOGBoIZIb08jEV5lYKs5WubvMEJdXO58W66hvw5TFS+C1mF8L
	vHNmvBjT4iITjjzDaQsRKTUUdBb0Lp+sALvV3NUq15hDLUykGW3mIA1QpZpIzE+lkGV6QSYCWP3
	TEeVyq6lPTHJzmOvp9Q2+qev2QWSH4LOQUQ8qOf/gJY90HpOTMXsS5BSkUUXCPj5l4b6T1Bvciq
	SwX9glADxd3yqllNLyA6iv2MVPL+xZFE5EFg7IdMI6qW9ElLXlMMHQHWaBB6RmoxTGPiO/nv7J7
	mVr/GmtISqsMtYR6h4=
X-Received: by 2002:a05:690c:9d:b0:8b0:e13c:2852 with SMTP id 00721157ae682-8b724d8af55mr14513817b3.7.1796745334301;
        Tue, 08 Dec 2026 07:55:34 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm61079057b3.1.2026.12.08.07.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:55:33 -0800 (PST)
Date: Tue, 08 Dec 2026 10:55:32 -0500
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
 senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when the
 list changes between reads
In-Reply-To: <axe8fqVW2WhYbG2V@ashevche-desk.local>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
 <axe8fqVW2WhYbG2V@ashevche-desk.local>
Message-ID: <axgodAGroPsmHVpK@chrisdown.name>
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
>This might be problematic when the list goes over 1 page. In such a case show
>simply may not give all the data. Also, if there are sleeping functions the
>output can take ages and produce stalls. I believe you need synchronisation
>of seq ops with other netconsole and/or console code.

I think that might be a bit outdated, perhaps? seq_read_iter() takes care
of that.

I also manually tested with 152 consoles which gives 5328 bytes, and
reading one byte at a time still gaves the right results.

But let me know if I missed something.

Thanks!

Chris
